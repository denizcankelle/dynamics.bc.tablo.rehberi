# Şirketler Arası İşlemler ve Konsolidasyon Modülü

[← Ana sayfa](../README.md) · 44 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`IC Partner`](#ic-partner) | Şirketler arası işlem ortakları | 25 |
| [`IC Setup`](#ic-setup) | Şirketler arası işlem kurulumu (tek satır) | 10 |
| [`IC G/L Account`](#ic-gl-account) | Şirketler arası ortak hesap planı | 7 |
| [`IC Dimension`](#ic-dimension) | Şirketler arası boyutlar | 4 |
| [`IC Dimension Value`](#ic-dimension-value) | Şirketler arası boyut değerleri | 8 |
| [`IC Bank Account`](#ic-bank-account) | Şirketler arası ortakların banka hesapları | 7 |
| [`IC Inbox Transaction`](#ic-inbox-transaction) | Şirketler arası gelen kutusu işlemleri | 14 |
| [`IC Outbox Transaction`](#ic-outbox-transaction) | Şirketler arası giden kutusu işlemleri | 12 |
| [`IC Inbox Jnl. Line`](#ic-inbox-jnl-line) | Gelen kutusundaki günlük satırları | 15 |
| [`IC Outbox Jnl. Line`](#ic-outbox-jnl-line) | Giden kutusundaki günlük satırları | 15 |
| [`IC Inbox Sales Header`](#ic-inbox-sales-header) | Gelen kutusundaki satış belgesi başlıkları | 25 |
| [`IC Inbox Sales Line`](#ic-inbox-sales-line) | Gelen kutusundaki satış belgesi satırları | 28 |
| [`IC Inbox Purchase Header`](#ic-inbox-purchase-header) | Gelen kutusundaki satınalma belgesi başlıkları | 30 |
| [`IC Inbox Purchase Line`](#ic-inbox-purchase-line) | Gelen kutusundaki satınalma belgesi satırları | 34 |
| [`IC Outbox Sales Header`](#ic-outbox-sales-header) | Giden kutusundaki satış belgesi başlıkları | 26 |
| [`IC Outbox Sales Line`](#ic-outbox-sales-line) | Giden kutusundaki satış belgesi satırları | 31 |
| [`IC Outbox Purchase Header`](#ic-outbox-purchase-header) | Giden kutusundaki satınalma belgesi başlıkları | 29 |
| [`IC Outbox Purchase Line`](#ic-outbox-purchase-line) | Giden kutusundaki satınalma belgesi satırları | 29 |
| [`Handled IC Inbox Trans.`](#handled-ic-inbox-trans) | İşlenmiş gelen kutusu işlemleri | 13 |
| [`Handled IC Outbox Trans.`](#handled-ic-outbox-trans) | İşlenmiş giden kutusu işlemleri | 13 |
| [`Business Unit`](#business-unit) | Konsolide edilen iş birimleri (şirketler) | 30 |
| [`Consolidation Account`](#consolidation-account) | Konsolidasyonda kullanılan hesaplar | 5 |
| [`Handled IC Inbox Jnl. Line`](#handled-ic-inbox-jnl-line) | İşlenmiş gelen kutusundaki günlük satırları | 15 |
| [`Handled IC Inbox Sales Header`](#handled-ic-inbox-sales-header) | İşlenmiş gelen kutusundaki satış belgesi başlıkları | 25 |
| [`Handled IC Inbox Sales Line`](#handled-ic-inbox-sales-line) | İşlenmiş gelen kutusundaki satış belgesi satırları | 28 |
| [`Handled IC Inbox Purch. Header`](#handled-ic-inbox-purch-header) | İşlenmiş gelen kutusundaki satınalma belgesi başlıkları | 30 |
| [`Handled IC Inbox Purch. Line`](#handled-ic-inbox-purch-line) | İşlenmiş gelen kutusundaki satınalma belgesi satırları | 33 |
| [`Handled IC Outbox Jnl. Line`](#handled-ic-outbox-jnl-line) | İşlenmiş giden kutusundaki günlük satırları | 15 |
| [`Handled IC Outbox Sales Header`](#handled-ic-outbox-sales-header) | İşlenmiş giden kutusundaki satış belgesi başlıkları | 26 |
| [`Handled IC Outbox Sales Line`](#handled-ic-outbox-sales-line) | İşlenmiş giden kutusundaki satış belgesi satırları | 31 |
| [`Handled IC Outbox Purch. Hdr`](#handled-ic-outbox-purch-hdr) | İşlenmiş giden kutusundaki satınalma belgesi başlıkları | 29 |
| [`Handled IC Outbox Purch. Line`](#handled-ic-outbox-purch-line) | İşlenmiş giden kutusundaki satınalma belgesi satırları | 29 |
| [`IC Comment Line`](#ic-comment-line) | Şirketler arası işlemlerin yorumları | 8 |
| [`IC Document Dimension`](#ic-document-dimension) | Şirketler arası belgelerin boyutları | 7 |
| [`IC Inbox/Outbox Jnl. Line Dim.`](#ic-inboxoutbox-jnl-line-dim) | Şirketler arası günlük satırlarının boyutları | 7 |
| [`IC Incoming Notification`](#ic-incoming-notification) | Başka ortamdaki ortaktan gelen işlem bildirimleri | 6 |
| [`IC Outgoing Notification`](#ic-outgoing-notification) | Başka ortamdaki ortağa gönderilen işlem bildirimleri | 6 |
| [`IC API Log`](#ic-api-log) | Şirketler arası API isteklerinin günlüğü | 9 |
| [`Business Unit Information`](#business-unit-information) | İş birimlerinin iletişim bilgileri | 16 |
| [`Business Unit Setup`](#business-unit-setup) | Konsolidasyona alınacak şirketler | 3 |
| [`Consolidation Setup`](#consolidation-setup) | API ile konsolidasyon ayarları (tek satır) | 5 |
| [`Consolidation Process`](#consolidation-process) | Konsolidasyon çalıştırmaları | 10 |
| [`Bus. Unit In Cons. Process`](#bus-unit-in-cons-process) | Konsolidasyon çalıştırmasındaki iş birimleri | 11 |
| [`Consolidation Log Entry`](#consolidation-log-entry) | Konsolidasyonda yapılan API isteklerinin günlüğü | 5 |

## IC Partner

Şirketler arası işlem ortakları

> Tablo numarası 413. SQL adı: Business Central'da `[ŞİRKET ADI$IC Partner$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Partner]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Inbox Type` | Enum |  | Gelen kutusu türü (0 Klasör, 1 Veritabanı, 2 E-posta, 3 Aktarım yok) | 4 |
| `Inbox Details` | Text | 250 | Gelen kutusu ayrıntısı | 5 |
| `Receivables Account` | Code | 20 | Alacaklar hesabı | 6 |
| `Payables Account` | Code | 20 | Borçlar hesabı | 7 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 8 |
| `Blocked` | Boolean |  | Bloke | 10 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 11 |
| `Customer No.` | Code | 20 | Müşteri numarası | 12 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 13 |
| `Outbound Sales Item No. Type` | Enum |  | Satışta kullanılacak ürün numarası türü (0 Sipariş, 1 Ortak stok numarası, 2 Ürün referansı) | 14 |
| `Outbound Purch. Item No. Type` | Enum |  | Alışta kullanılacak ürün numarası türü (0 Sipariş, 1 Ortak stok numarası, 2 Ürün referansı, 3 Satıcının ürün numarası) | 15 |
| `Cost Distribution in LCY` | Boolean |  | Maliyeti yerel para biriminde dağıt | 16 |
| `Auto. Accept Transactions` | Boolean |  | İşlemleri kendiliğinden kabul et | 17 |
| `Data Exchange Type` | Enum |  | Veri alışverişi türü (0 Veritabanı, 1 API) | 18 |
| `Connection Url Key` | Guid |  | Bağlantı adresinin saklama anahtarı | 100 |
| `Company Id Key` | Guid |  | Şirket kimliğinin saklama anahtarı | 101 |
| `Client Id Key` | Guid |  | İstemci kimliğinin saklama anahtarı | 102 |
| `Client Secret Key` | Guid |  | İstemci gizli bilgisinin saklama anahtarı | 103 |
| `Redirect Url key` | Guid |  | Yönlendirme adresinin saklama anahtarı | 105 |
| `Token Key` | Guid |  | Erişim belirtecinin saklama anahtarı | 106 |
| `Token Expiration Time` | DateTime |  | Erişim belirtecinin bitiş zamanı | 107 |
| `Token Endpoint Key` | Guid |  | Belirteç adresinin saklama anahtarı | 108 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Inbox Details` | [`Company`](30-platform.md#company) | Name ile eşleşir |
| `Receivables Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payables Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |

## IC Setup

Şirketler arası işlem kurulumu (tek satır)

> Tablo numarası 443. SQL adı: Business Central'da `[ŞİRKET ADI$IC Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `IC Inbox Type` | Option |  | Kendi gelen kutusu türü (0 Klasör, 1 Veritabanı) | 3 |
| `IC Inbox Details` | Text | 250 | Kendi gelen kutusu ayrıntısı | 4 |
| `Auto. Send Transactions` | Boolean |  | İşlemleri kendiliğinden gönder | 5 |
| `Default IC Gen. Jnl. Template` | Code | 10 | Varsayılan günlük şablonu | 6 |
| `Default IC Gen. Jnl. Batch` | Code | 10 | Varsayılan günlük grubu | 7 |
| `Partner Code for Acc. Syn.` | Code | 20 | Hesap eşitlemesinde kullanılan ortak | 8 |
| `Transaction Notifications` | Boolean |  | İşlem bildirimleri | 9 |
| `Log API Requests` | Boolean |  | API isteklerini günlüğe yaz | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default IC Gen. Jnl. Template` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Default IC Gen. Jnl. Batch` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Default IC Gen. Jnl. Template |
| `Partner Code for Acc. Syn.` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC G/L Account

Şirketler arası ortak hesap planı

> Tablo numarası 410. SQL adı: Business Central'da `[ŞİRKET ADI$IC G_L Account$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC G_L Account]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Account Type` | Enum |  | Hesap türü (0 Kayıt, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 3 |
| `Income/Balance` | Enum |  | Gelir tablosu ya da bilanço hesabı (0 Gelir tablosu, 1 Bilanço) | 4 |
| `Blocked` | Boolean |  | Bloke | 5 |
| `Map-to G/L Acc. No.` | Code | 20 | Eşlenen ana hesap numarası | 6 |
| `Indentation` | Integer |  | Girinti düzeyi | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Map-to G/L Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## IC Dimension

Şirketler arası boyutlar

> Tablo numarası 411. SQL adı: Business Central'da `[ŞİRKET ADI$IC Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Dimension]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 30 | Ad | 2 |
| `Blocked` | Boolean |  | Bloke | 3 |
| `Map-to Dimension Code` | Code | 20 | Eşlenen boyut kodu | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Map-to Dimension Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |

## IC Dimension Value

Şirketler arası boyut değerleri

> Tablo numarası 412. SQL adı: Business Central'da `[ŞİRKET ADI$IC Dimension Value$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Dimension Value]`.

**Birincil anahtar:** `Dimension Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Dimension Code` | Code | 20 | Boyut kodu | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Name` | Text | 50 | Ad | 3 |
| `Dimension Value Type` | Option |  | Boyut değeri türü (0 Standart, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 4 |
| `Blocked` | Boolean |  | Bloke | 5 |
| `Map-to Dimension Code` | Code | 20 | Eşlenen boyut kodu | 6 |
| `Map-to Dimension Value Code` | Code | 20 | Eşlenen boyut değeri kodu | 7 |
| `Indentation` | Integer |  | Girinti düzeyi | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Dimension Code` | [`IC Dimension`](#ic-dimension) | Code ile eşleşir |
| `Map-to Dimension Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Map-to Dimension Value Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Dimension Code = Map-to Dimension Code |

## IC Bank Account

Şirketler arası ortakların banka hesapları

> Tablo numarası 422. SQL adı: Business Central'da `[ŞİRKET ADI$IC Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Bank Account]`.

**Birincil anahtar:** `No.`, `IC Partner Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Bank Account No.` | Text | 30 | Banka hesap numarası | 4 |
| `Blocked` | Boolean |  | Bloke | 5 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 6 |
| `IBAN` | Code | 50 | IBAN | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## IC Inbox Transaction

Şirketler arası gelen kutusu işlemleri

> Tablo numarası 418. SQL adı: Business Central'da `[ŞİRKET ADI$IC Inbox Transaction$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Inbox Transaction]`.

**Birincil anahtar:** `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Document Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Source Type` | Enum |  | Kaynak türü (0 Günlük, 1 Satış belgesi, 2 Satınalma belgesi); kaldırılacak | 3 |
| `IC Source Type` | Enum |  | Şirketler arası kaynak türü (0 Günlük, 1 Satış belgesi, 2 Satınalma belgesi) | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Geri ödeme, 5 Sipariş, 6 İade siparişi) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 8 |
| `Document Date` | Date |  | Belge tarihi | 9 |
| `Line Action` | Option |  | Satır işlemi (0 İşlem yok, 1 Kabul, 2 Ortağa geri gönder, 3 İptal) | 10 |
| `Original Document No.` | Code | 20 | İlk belge numarası | 11 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 13 |
| `IC Account Type` | Enum |  | Şirketler arası hesap türü (0 Ana hesap, 1 Banka hesabı) | 14 |
| `IC Account No.` | Code | 20 | Şirketler arası hesap numarası | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Outbox Transaction

Şirketler arası giden kutusu işlemleri

> Tablo numarası 414. SQL adı: Business Central'da `[ŞİRKET ADI$IC Outbox Transaction$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Outbox Transaction]`.

**Birincil anahtar:** `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Document Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `IC Source Type` | Enum |  | Şirketler arası kaynak türü (0 Günlük, 1 Satış belgesi, 2 Satınalma belgesi) | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Geri ödeme, 5 Sipariş, 6 İade siparişi) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 8 |
| `Document Date` | Date |  | Belge tarihi | 9 |
| `Line Action` | Option |  | Satır işlemi (0 İşlem yok, 1 Ortağa gönder, 2 Gelen kutusuna geri al, 3 İptal) | 10 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 13 |
| `IC Account Type` | Enum |  | Şirketler arası hesap türü (0 Ana hesap, 1 Banka hesabı) | 14 |
| `IC Account No.` | Code | 20 | Şirketler arası hesap numarası | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Inbox Jnl. Line

Gelen kutusundaki günlük satırları

> Tablo numarası 419. SQL adı: Business Central'da `[ŞİRKET ADI$IC Inbox Jnl_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Inbox Jnl_ Line]`.

**Birincil anahtar:** `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Account Type` | Option |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Şirketler arası ortak, 4 Banka hesabı) | 4 |
| `Account No.` | Code | 20 | Hesap numarası | 5 |
| `Amount` | Decimal |  | Tutar | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `VAT Amount` | Decimal |  | KDV tutarı | 8 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 9 |
| `Due Date` | Date |  | Vade tarihi | 11 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 12 |
| `Payment Discount Date` | Date |  | Peşin iskontosu tarihi | 13 |
| `Quantity` | Decimal |  | Miktar | 14 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 15 |
| `Document No.` | Code | 20 | Belge numarası | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |
| `Account No.` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`IC Partner`](#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |

## IC Outbox Jnl. Line

Giden kutusundaki günlük satırları

> Tablo numarası 415. SQL adı: Business Central'da `[ŞİRKET ADI$IC Outbox Jnl_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Outbox Jnl_ Line]`.

**Birincil anahtar:** `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Account Type` | Option |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Şirketler arası ortak, 4 Banka hesabı) | 4 |
| `Account No.` | Code | 20 | Hesap numarası | 5 |
| `Amount` | Decimal |  | Tutar | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `VAT Amount` | Decimal |  | KDV tutarı | 8 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 9 |
| `Due Date` | Date |  | Vade tarihi | 11 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 12 |
| `Payment Discount Date` | Date |  | Peşin iskontosu tarihi | 13 |
| `Quantity` | Decimal |  | Miktar | 14 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 15 |
| `Document No.` | Code | 20 | Belge numarası | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |
| `Account No.` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`IC Partner`](#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Account No.` | [`IC Bank Account`](#ic-bank-account) | anahtarla eşleşir; Account Type = Bank Account iken |

## IC Inbox Sales Header

Gelen kutusundaki satış belgesi başlıkları

> Tablo numarası 434. SQL adı: Business Central'da `[ŞİRKET ADI$IC Inbox Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Inbox Sales Header]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 5 İade siparişi) | 1 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `External Document No.` | Code | 35 | Dış belge numarası | 100 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 201 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 202 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Inbox Sales Line

Gelen kutusundaki satış belgesi satırları

> Tablo numarası 435. SQL adı: Business Central'da `[ŞİRKET ADI$IC Inbox Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Inbox Sales Line]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Sipariş, 1 Fatura, 2 Alacak dekontu, 3 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 126 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 127 |
| `Item Ref.` | Option |  | Ürün referansı (0 Yerel stok numarası, 1 Çapraz referans, 2 Satıcının ürün numarası) | 128 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; IC Partner Ref. Type = boş iken |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; IC Partner Ref. Type = G/L Account iken |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | No. ile eşleşir; IC Partner Ref. Type = Item iken |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; IC Partner Ref. Type = Charge (Item) iken |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Inbox Purchase Header

Gelen kutusundaki satınalma belgesi başlıkları

> Tablo numarası 436. SQL adı: Business Central'da `[ŞİRKET ADI$IC Inbox Purchase Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Inbox Purchase Header]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 5 İade siparişi) | 1 |
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Vendor Order No.` | Code | 35 | Satıcının sipariş numarası | 66 |
| `Vendor Invoice No.` | Code | 35 | Satıcının fatura numarası | 68 |
| `Vendor Cr. Memo No.` | Code | 35 | Satıcının alacak dekontu numarası | 69 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 201 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 202 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Inbox Purchase Line

Gelen kutusundaki satınalma belgesi satırları

> Tablo numarası 437. SQL adı: Business Central'da `[ŞİRKET ADI$IC Inbox Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Inbox Purchase Line]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Sipariş, 1 Fatura, 2 Alacak dekontu, 3 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Receipt No.` | Code | 20 | Mal girişi numarası | 63 |
| `Receipt Line No.` | Integer |  | Mal girişi satır numarası | 64 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 126 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 127 |
| `Item Ref.` | Option |  | Ürün referansı (0 Yerel stok numarası, 1 Çapraz referans, 2 Satıcının ürün numarası) | 128 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |
| `Return Shipment No.` | Code | 20 | İade sevkiyatı numarası | 6600 |
| `Return Shipment Line No.` | Integer |  | İade sevkiyatı satır numarası | 6601 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; IC Partner Ref. Type = boş iken |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; IC Partner Ref. Type = G/L Account iken |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | No. ile eşleşir; IC Partner Ref. Type = Item iken |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; IC Partner Ref. Type = Charge (Item) iken |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Outbox Sales Header

Giden kutusundaki satış belgesi başlıkları

> Tablo numarası 426. SQL adı: Business Central'da `[ŞİRKET ADI$IC Outbox Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Outbox Sales Header]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 5 İade siparişi) | 1 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Order No.` | Code | 20 | Sipariş numarası | 44 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `External Document No.` | Code | 35 | Dış belge numarası | 100 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 201 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 202 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Outbox Sales Line

Giden kutusundaki satış belgesi satırları

> Tablo numarası 427. SQL adı: Business Central'da `[ŞİRKET ADI$IC Outbox Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Outbox Sales Line]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Sipariş, 1 Fatura, 2 Alacak dekontu, 3 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 63 |
| `Shipment Line No.` | Integer |  | Sevkiyat satır numarası | 64 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 126 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 127 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Return Receipt No.` | Code | 20 | İade girişi numarası | 6600 |
| `Return Receipt Line No.` | Integer |  | İade girişi satır numarası | 6601 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; IC Partner Ref. Type = boş iken |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; IC Partner Ref. Type = G/L Account iken |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | No. ile eşleşir; IC Partner Ref. Type = Item iken |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; IC Partner Ref. Type = Charge (Item) iken |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Outbox Purchase Header

Giden kutusundaki satınalma belgesi başlıkları

> Tablo numarası 428. SQL adı: Business Central'da `[ŞİRKET ADI$IC Outbox Purchase Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Outbox Purchase Header]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 5 İade siparişi) | 1 |
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Vendor Invoice No.` | Code | 35 | Satıcının fatura numarası | 68 |
| `Vendor Cr. Memo No.` | Code | 35 | Satıcının alacak dekontu numarası | 69 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 201 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 202 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Outbox Purchase Line

Giden kutusundaki satınalma belgesi satırları

> Tablo numarası 429. SQL adı: Business Central'da `[ŞİRKET ADI$IC Outbox Purchase Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Outbox Purchase Line]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Sipariş, 1 Fatura, 2 Alacak dekontu, 3 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 126 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 127 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; IC Partner Ref. Type = boş iken |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; IC Partner Ref. Type = G/L Account iken |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | No. ile eşleşir; IC Partner Ref. Type = Item iken |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; IC Partner Ref. Type = Charge (Item) iken |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Handled IC Inbox Trans.

İşlenmiş gelen kutusu işlemleri

> Tablo numarası 420. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Inbox Trans_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Inbox Trans_]`.

**Birincil anahtar:** `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Document Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Source Type` | Enum |  | Kaynak türü (0 Günlük, 1 Satış belgesi, 2 Satınalma belgesi); kaldırılacak | 3 |
| `IC Source Type` | Enum |  | Şirketler arası kaynak türü (0 Günlük, 1 Satış belgesi, 2 Satınalma belgesi) | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Geri ödeme, 5 Sipariş, 6 İade siparişi) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 8 |
| `Document Date` | Date |  | Belge tarihi | 9 |
| `Status` | Option |  | Durum (0 Kabul edildi, 1 Kaydedildi, 2 boş, 3 Ortağa geri gönderildi, 4 İptal edildi) | 10 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 13 |
| `IC Account Type` | Enum |  | Şirketler arası hesap türü (0 Ana hesap, 1 Banka hesabı) | 14 |
| `IC Account No.` | Code | 20 | Şirketler arası hesap numarası | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Handled IC Outbox Trans.

İşlenmiş giden kutusu işlemleri

> Tablo numarası 416. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Outbox Trans_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Outbox Trans_]`.

**Birincil anahtar:** `Transaction No.`, `IC Partner Code`, `Transaction Source`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Source Type` | Enum |  | Kaynak türü (0 Günlük, 1 Satış belgesi, 2 Satınalma belgesi); kaldırılacak | 3 |
| `IC Source Type` | Enum |  | Şirketler arası kaynak türü (0 Günlük, 1 Satış belgesi, 2 Satınalma belgesi) | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Geri ödeme, 5 Sipariş, 6 İade siparişi) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 8 |
| `Document Date` | Date |  | Belge tarihi | 9 |
| `Status` | Option |  | Durum (0 Ortağa gönderildi, 1 Ret ortağa gönderildi, 2 İptal edildi) | 11 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 13 |
| `IC Account Type` | Enum |  | Şirketler arası hesap türü (0 Ana hesap, 1 Banka hesabı) | 14 |
| `IC Account No.` | Code | 20 | Şirketler arası hesap numarası | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Business Unit

Konsolide edilen iş birimleri (şirketler)

> Tablo numarası 220. SQL adı: Business Central'da `[ŞİRKET ADI$Business Unit$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Business Unit]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Consolidate` | Boolean |  | Konsolide edilsin | 2 |
| `Consolidation %` | Decimal |  | Konsolidasyon oranı (%) | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 4 |
| `Ending Date` | Date |  | Bitiş tarihi | 5 |
| `Income Currency Factor` | Decimal |  | Gelir tablosu kur çarpanı | 6 |
| `Balance Currency Factor` | Decimal |  | Bilanço kur çarpanı | 7 |
| `Exch. Rate Losses Acc.` | Code | 20 | Kur zararı hesabı | 8 |
| `Exch. Rate Gains Acc.` | Code | 20 | Kur kârı hesabı | 9 |
| `Residual Account` | Code | 20 | Artık fark hesabı | 10 |
| `Last Balance Currency Factor` | Decimal |  | Son bilanço kur çarpanı | 11 |
| `Name` | Text | 100 | Ad | 12 |
| `Company Name` | Text | 30 | Şirket adı | 13 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 14 |
| `Comp. Exch. Rate Gains Acc.` | Code | 20 | Bileşik kur kârı hesabı | 15 |
| `Comp. Exch. Rate Losses Acc.` | Code | 20 | Bileşik kur zararı hesabı | 16 |
| `Equity Exch. Rate Gains Acc.` | Code | 20 | Özkaynak kur kârı hesabı | 17 |
| `Equity Exch. Rate Losses Acc.` | Code | 20 | Özkaynak kur zararı hesabı | 18 |
| `Minority Exch. Rate Gains Acc.` | Code | 20 | Azınlık payı kur kârı hesabı | 19 |
| `Minority Exch. Rate Losses Acc` | Code | 20 | Azınlık payı kur zararı hesabı | 20 |
| `Currency Exchange Rate Table` | Option |  | Kullanılacak kur tablosu (0 Yerel, 1 İş birimi) | 21 |
| `Data Source` | Option |  | Veri kaynağı (0 Yerel para birimi, 1 Ek raporlama para birimi) | 22 |
| `File Format` | Enum |  | Dosya biçimi (0 Sürüm 4.00 ve sonrası (.xml), 1 Sürüm 3.70 ve öncesi (.txt)) | 23 |
| `Last Run` | Date |  | Son çalıştırma tarihi | 24 |
| `Default Data Import Method` | Option |  | Varsayılan veri alma yöntemi (0 Veritabanı, 1 API) | 25 |
| `BC API URL` | Text | 2048 | Veri alınan Business Central API adresi | 26 |
| `AAD Tenant ID` | Guid |  | Microsoft Entra kiracı kimliği | 27 |
| `External Company Id` | Guid |  | Dış şirketin GUID değeri | 28 |
| `External Company Name` | Text | 1024 | Dış şirketin adı | 29 |
| `Log Requests` | Boolean |  | İstekleri günlüğe yaz | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Residual Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Company Name` | [`Company`](30-platform.md#company) | Name ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Comp. Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Comp. Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Equity Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Equity Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Minority Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Minority Exch. Rate Losses Acc` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Consolidation Account

Konsolidasyonda kullanılan hesaplar

> Tablo numarası 1829. SQL adı: Business Central'da `[ŞİRKET ADI$Consolidation Account$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Consolidation Account]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Income/Balance` | Enum |  | Gelir tablosu ya da bilanço hesabı (0 Gelir tablosu, 1 Bilanço) | 3 |
| `Blocked` | Boolean |  | Bloke | 4 |
| `Direct Posting` | Boolean |  | Doğrudan kayda açık mı | 5 |

## Handled IC Inbox Jnl. Line

İşlenmiş gelen kutusundaki günlük satırları

> Tablo numarası 421. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Inbox Jnl_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Inbox Jnl_ Line]`.

**Birincil anahtar:** `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Account Type` | Option |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Şirketler arası ortak, 4 Banka hesabı) | 4 |
| `Account No.` | Code | 20 | Hesap numarası | 5 |
| `Amount` | Decimal |  | Tutar | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `VAT Amount` | Decimal |  | KDV tutarı | 8 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 9 |
| `Due Date` | Date |  | Vade tarihi | 11 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 12 |
| `Payment Discount Date` | Date |  | Peşin iskontosu tarihi | 13 |
| `Quantity` | Decimal |  | Miktar | 14 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 15 |
| `Document No.` | Code | 20 | Belge numarası | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |
| `Account No.` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`IC Partner`](#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |

## Handled IC Inbox Sales Header

İşlenmiş gelen kutusundaki satış belgesi başlıkları

> Tablo numarası 438. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Inbox Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Inbox Sales Header]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 5 İade siparişi) | 1 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `External Document No.` | Code | 35 | Dış belge numarası | 100 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 201 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 202 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Handled IC Inbox Sales Line

İşlenmiş gelen kutusundaki satış belgesi satırları

> Tablo numarası 439. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Inbox Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Inbox Sales Line]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Sipariş, 1 Fatura, 2 Alacak dekontu, 3 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 126 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 127 |
| `Item Ref.` | Option |  | Ürün referansı (0 Yerel stok numarası, 1 Çapraz referans, 2 Satıcının ürün numarası) | 128 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; IC Partner Ref. Type = boş iken |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; IC Partner Ref. Type = G/L Account iken |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | No. ile eşleşir; IC Partner Ref. Type = Item iken |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; IC Partner Ref. Type = Charge (Item) iken |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Handled IC Inbox Purch. Header

İşlenmiş gelen kutusundaki satınalma belgesi başlıkları

> Tablo numarası 440. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Inbox Purch_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Inbox Purch_ Header]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 5 İade siparişi) | 1 |
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Vendor Order No.` | Code | 35 | Satıcının sipariş numarası | 66 |
| `Vendor Invoice No.` | Code | 35 | Satıcının fatura numarası | 68 |
| `Vendor Cr. Memo No.` | Code | 35 | Satıcının alacak dekontu numarası | 69 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 201 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 202 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Handled IC Inbox Purch. Line

İşlenmiş gelen kutusundaki satınalma belgesi satırları

> Tablo numarası 441. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Inbox Purch_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Inbox Purch_ Line]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Sipariş, 1 Fatura, 2 Alacak dekontu, 3 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Receipt No.` | Code | 20 | Mal girişi numarası | 63 |
| `Receipt Line No.` | Integer |  | Mal girişi satır numarası | 64 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 126 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Ortak geri gönderdi, 1 Ortak oluşturdu) | 127 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |
| `Return Shipment No.` | Code | 20 | İade sevkiyatı numarası | 6600 |
| `Return Shipment Line No.` | Integer |  | İade sevkiyatı satır numarası | 6601 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; IC Partner Ref. Type = boş iken |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; IC Partner Ref. Type = G/L Account iken |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | No. ile eşleşir; IC Partner Ref. Type = Item iken |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; IC Partner Ref. Type = Charge (Item) iken |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Handled IC Outbox Jnl. Line

İşlenmiş giden kutusundaki günlük satırları

> Tablo numarası 417. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Outbox Jnl_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Outbox Jnl_ Line]`.

**Birincil anahtar:** `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Account Type` | Option |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Şirketler arası ortak, 4 Banka hesabı) | 4 |
| `Account No.` | Code | 20 | Hesap numarası | 5 |
| `Amount` | Decimal |  | Tutar | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `VAT Amount` | Decimal |  | KDV tutarı | 8 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 9 |
| `Due Date` | Date |  | Vade tarihi | 11 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 12 |
| `Payment Discount Date` | Date |  | Peşin iskontosu tarihi | 13 |
| `Quantity` | Decimal |  | Miktar | 14 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 15 |
| `Document No.` | Code | 20 | Belge numarası | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |
| `Account No.` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`IC Partner`](#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Account No.` | [`IC Bank Account`](#ic-bank-account) | anahtarla eşleşir; Account Type = Bank Account iken |

## Handled IC Outbox Sales Header

İşlenmiş giden kutusundaki satış belgesi başlıkları

> Tablo numarası 430. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Outbox Sales Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Outbox Sales Header]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 5 İade siparişi) | 1 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 4 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Order No.` | Code | 20 | Sipariş numarası | 44 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `External Document No.` | Code | 35 | Dış belge numarası | 100 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 201 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 202 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Handled IC Outbox Sales Line

İşlenmiş giden kutusundaki satış belgesi satırları

> Tablo numarası 431. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Outbox Sales Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Outbox Sales Line]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Sipariş, 1 Fatura, 2 Alacak dekontu, 3 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Shipment No.` | Code | 20 | Sevkiyat numarası | 63 |
| `Shipment Line No.` | Integer |  | Sevkiyat satır numarası | 64 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 126 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 127 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Return Receipt No.` | Code | 20 | İade girişi numarası | 6600 |
| `Return Receipt Line No.` | Integer |  | İade girişi satır numarası | 6601 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; IC Partner Ref. Type = boş iken |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; IC Partner Ref. Type = G/L Account iken |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | No. ile eşleşir; IC Partner Ref. Type = Item iken |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; IC Partner Ref. Type = Charge (Item) iken |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Handled IC Outbox Purch. Hdr

İşlenmiş giden kutusundaki satınalma belgesi başlıkları

> Tablo numarası 432. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Outbox Purch_ Hdr$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Outbox Purch_ Hdr]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 5 İade siparişi) | 1 |
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 4 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 11 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 13 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 15 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 16 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 21 |
| `Due Date` | Date |  | Vade tarihi | 24 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 25 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 26 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 32 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 35 |
| `Vendor Invoice No.` | Code | 35 | Satıcının fatura numarası | 68 |
| `Vendor Cr. Memo No.` | Code | 35 | Satıcının alacak dekontu numarası | 69 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 72 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 91 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 92 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 93 |
| `Document Date` | Date |  | Belge tarihi | 99 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 201 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 202 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Buy-from Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## Handled IC Outbox Purch. Line

İşlenmiş giden kutusundaki satınalma belgesi satırları

> Tablo numarası 433. SQL adı: Business Central'da `[ŞİRKET ADI$Handled IC Outbox Purch_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Handled IC Outbox Purch_ Line]`.

**Birincil anahtar:** `IC Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Sipariş, 1 Fatura, 2 Alacak dekontu, 3 İade siparişi) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 12 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 22 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 27 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 28 |
| `Amount` | Decimal |  | Tutar | 29 |
| `Amount Including VAT` | Decimal |  | KDV dahil tutar | 30 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 54 |
| `Inv. Discount Amount` | Decimal |  | Fatura iskontosu tutarı | 69 |
| `Drop Shipment` | Boolean |  | Doğrudan sevkiyat (satıcıdan müşteriye) | 73 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 91 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 99 |
| `Unit Cost` | Decimal |  | Birim maliyet | 100 |
| `Line Amount` | Decimal |  | Satır tutarı | 103 |
| `VAT Difference` | Decimal |  | KDV farkı | 104 |
| `IC Partner Ref. Type` | Enum |  | Şirketler arası ortağın referans türü (0 boş, 1 Ana hesap, 2 Stok, 5 Ek maliyet, 6 Çapraz referans, 7 Ortak stok numarası, 8 Satıcının ürün numarası) | 107 |
| `IC Partner Reference` | Code | 20 | Şirketler arası ortağın referansı | 108 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 125 |
| `IC Transaction No.` | Integer |  | Şirketler arası işlem numarası | 126 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 127 |
| `IC Item Reference No.` | Code | 50 | Şirketler arası ürün referans numarası | 138 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Requested Receipt Date` | Date |  | İstenen teslim alma tarihi | 5790 |
| `Promised Receipt Date` | Date |  | Söz verilen teslim alma tarihi | 5791 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Reference` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; IC Partner Ref. Type = boş iken |
| `IC Partner Reference` | [`IC G/L Account`](#ic-gl-account) | No. ile eşleşir; IC Partner Ref. Type = G/L Account iken |
| `IC Partner Reference` | [`Item`](08-stok.md#item) | No. ile eşleşir; IC Partner Ref. Type = Item iken |
| `IC Partner Reference` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; IC Partner Ref. Type = Charge (Item) iken |
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Comment Line

Şirketler arası işlemlerin yorumları

> Tablo numarası 424. SQL adı: Business Central'da `[ŞİRKET ADI$IC Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Comment Line]`.

**Birincil anahtar:** `Table Name`, `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Option |  | Tablo adı (0 Gelen kutusu işlemi, 1 Giden kutusu işlemi, 2 İşlenmiş gelen işlem, 3 İşlenmiş giden işlem) | 1 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 2 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Date` | Date |  | Tarih | 5 |
| `Comment` | Text | 50 | Yorum | 6 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Reddedildi, 1 Oluşturuldu) | 7 |
| `Created By IC Partner Code` | Code | 20 | Yorumu yazan ortağın kodu | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |

## IC Document Dimension

Şirketler arası belgelerin boyutları

> Tablo numarası 442. SQL adı: Business Central'da `[ŞİRKET ADI$IC Document Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Document Dimension]`.

**Birincil anahtar:** `Table ID`, `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`, `Dimension Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 2 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 3 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Bu şirket reddetti, 1 Bu şirket oluşturdu) | 4 |
| `Line No.` | Integer |  | Satır numarası | 5 |
| `Dimension Code` | Code | 20 | Boyut kodu | 6 |
| `Dimension Value Code` | Code | 20 | Boyut değeri kodu | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |
| `Dimension Code` | [`IC Dimension`](#ic-dimension) | Code ile eşleşir |
| `Dimension Value Code` | [`IC Dimension Value`](#ic-dimension-value) | Code ile eşleşir; Dimension Code = Dimension Code |

## IC Inbox/Outbox Jnl. Line Dim.

Şirketler arası günlük satırlarının boyutları

> Tablo numarası 423. SQL adı: Business Central'da `[ŞİRKET ADI$IC Inbox_Outbox Jnl_ Line Dim_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Inbox_Outbox Jnl_ Line Dim_]`.

**Birincil anahtar:** `Table ID`, `Transaction No.`, `IC Partner Code`, `Transaction Source`, `Line No.`, `Dimension Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Dimension Code` | Code | 20 | Boyut kodu | 5 |
| `Dimension Value Code` | Code | 20 | Boyut değeri kodu | 6 |
| `Transaction Source` | Option |  | İşlemin kaynağı (0 Reddedildi, 1 Oluşturuldu) | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `IC Partner Code` | [`IC Partner`](#ic-partner) | Code ile eşleşir |
| `Dimension Code` | [`IC Dimension`](#ic-dimension) | Code ile eşleşir |
| `Dimension Value Code` | [`IC Dimension Value`](#ic-dimension-value) | Code ile eşleşir; Dimension Code = Dimension Code |

## IC Incoming Notification

Başka ortamdaki ortaktan gelen işlem bildirimleri

> Tablo numarası 613. SQL adı: Business Central'da `[ŞİRKET ADI$IC Incoming Notification$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Incoming Notification]`.

**Birincil anahtar:** `Operation ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Operation ID` | Guid |  | İşlemin kimliği (GUID) | 1 |
| `Source IC Partner Code` | Code | 20 | Kaynak ortağın kodu | 2 |
| `Target IC Partner Code` | Code | 20 | Hedef ortağın kodu | 3 |
| `Notified DateTime` | DateTime |  | Bildirim zamanı | 10 |
| `Status` | Option |  | Durum (0 Oluşturuldu, 1 Başarısız, 2 İşlendi, 3 Silme planlanamadı) | 20 |
| `Error Message` | Blob |  | Hata iletisi | 21 |

## IC Outgoing Notification

Başka ortamdaki ortağa gönderilen işlem bildirimleri

> Tablo numarası 612. SQL adı: Business Central'da `[ŞİRKET ADI$IC Outgoing Notification$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC Outgoing Notification]`.

**Birincil anahtar:** `Operation ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Operation ID` | Guid |  | İşlemin kimliği (GUID) | 1 |
| `Source IC Partner Code` | Code | 20 | Kaynak ortağın kodu | 2 |
| `Target IC Partner Code` | Code | 20 | Hedef ortağın kodu | 3 |
| `Notified DateTime` | DateTime |  | Bildirim zamanı | 10 |
| `Status` | Option |  | Durum (0 Oluşturuldu, 1 Başarısız, 2 Bildirildi, 3 Silinmek üzere sırada, 4 Silme planlanamadı) | 20 |
| `Error Message` | Blob |  | Hata iletisi | 21 |

## IC API Log

Şirketler arası API isteklerinin günlüğü

> Tablo numarası 444. SQL adı: Business Central'da `[ŞİRKET ADI$IC API Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$IC API Log]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | BigInteger |  | Kayıt numarası | 1 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 2 |
| `Direction` | Option |  | Yön (0 Giden, 1 Gelen) | 3 |
| `Method` | Text | 10 | HTTP yöntemi | 4 |
| `Request URI` | Blob |  | İstek adresi | 5 |
| `Request URI Preview` | Text | 250 | İstek adresinin önizlemesi | 6 |
| `Request Body` | Blob |  | İstek gövdesi | 7 |
| `Response Body` | Blob |  | Yanıt gövdesi | 8 |
| `Status Code` | Integer |  | Durum kodu | 9 |

## Business Unit Information

İş birimlerinin iletişim bilgileri

> Tablo numarası 1828. SQL adı: Business Central'da `[ŞİRKET ADI$Business Unit Information$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Business Unit Information]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 30 | Ad | 2 |
| `Company Name` | Text | 30 | Şirket adı | 3 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 4 |
| `Currency Exchange Rate Table` | Option |  | Kullanılacak kur tablosu (0 Yerel, 1 İş birimi) | 5 |
| `Starting Date` | Date |  | Başlangıç tarihi | 6 |
| `Ending Date` | Date |  | Bitiş tarihi | 7 |
| `Exch. Rate Gains Acc.` | Code | 20 | Kur kârı hesabı | 8 |
| `Exch. Rate Losses Acc.` | Code | 20 | Kur zararı hesabı | 9 |
| `Residual Account` | Code | 20 | Artık fark hesabı | 10 |
| `Comp. Exch. Rate Gains Acc.` | Code | 20 | Bileşik kur kârı hesabı | 11 |
| `Comp. Exch. Rate Losses Acc.` | Code | 20 | Bileşik kur zararı hesabı | 12 |
| `Equity Exch. Rate Gains Acc.` | Code | 20 | Özkaynak kur kârı hesabı | 13 |
| `Equity Exch. Rate Losses Acc.` | Code | 20 | Özkaynak kur zararı hesabı | 14 |
| `Minority Exch. Rate Gains Acc.` | Code | 20 | Azınlık payı kur kârı hesabı | 15 |
| `Minority Exch. Rate Losses Acc` | Code | 20 | Azınlık payı kur zararı hesabı | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Residual Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Comp. Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Comp. Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Equity Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Equity Exch. Rate Losses Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Minority Exch. Rate Gains Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Minority Exch. Rate Losses Acc` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Business Unit Setup

Konsolidasyona alınacak şirketler

> Tablo numarası 1827. SQL adı: Business Central'da `[ŞİRKET ADI$Business Unit Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Business Unit Setup]`.

**Birincil anahtar:** `Company Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Company Name` | Text | 30 | Şirket adı | 1 |
| `Include` | Boolean |  | Dahil et | 2 |
| `Completed` | Boolean |  | Tamamlandı | 3 |

## Consolidation Setup

API ile konsolidasyon ayarları (tek satır)

> Tablo numarası 1833. SQL adı: Business Central'da `[ŞİRKET ADI$Consolidation Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Consolidation Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `MaxAttempts429` | Integer |  | 429 yanıtında en çok deneme | 2 |
| `WaitMsRetries` | Integer |  | Denemeler arası bekleme (milisaniye) | 3 |
| `PageSize` | Integer |  | Bir istekte alınacak kayıt sayısı | 4 |
| `MaxAttempts` | Integer |  | En çok deneme sayısı | 5 |

## Consolidation Process

Konsolidasyon çalıştırmaları

> Tablo numarası 1830. SQL adı: Business Central'da `[ŞİRKET ADI$Consolidation Process$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Consolidation Process]`.

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Integer |  | Kayıt numarası | 1 |
| `Status` | Option |  | Durum (0 Başlamadı, 1 Sürüyor, 2 Başarısız, 3 Tamamlandı) | 2 |
| `Starting Date` | Date |  | Başlangıç tarihi | 3 |
| `Ending Date` | Date |  | Bitiş tarihi | 4 |
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 5 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 6 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Parent Currency Code` | Code | 10 | Ana şirketin para birimi kodu | 8 |
| `Dimensions to Transfer` | Text | 250 | Aktarılacak boyutlar | 9 |
| `Error` | Text | 2048 | Hata metni | 10 |

## Bus. Unit In Cons. Process

Konsolidasyon çalıştırmasındaki iş birimleri

> Tablo numarası 1831. SQL adı: Business Central'da `[ŞİRKET ADI$Bus_ Unit In Cons_ Process$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bus_ Unit In Cons_ Process]`.

**Birincil anahtar:** `Consolidation Process Id`, `Business Unit Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Consolidation Process Id` | Integer |  | Konsolidasyon çalıştırmasının numarası | 1 |
| `Business Unit Code` | Code | 20 | İş birimi kodu | 2 |
| `Default Data Import Method` | Option |  | Varsayılan veri alma yöntemi (0 Veritabanı, 1 API); FlowField, SQL'de yok, kaynağı Business Unit | 3 |
| `Status` | Option |  | Durum (0 Başlamadı, 1 Veri alınıyor, 2 Konsolide ediliyor, 3 Bitti, 4 Hata) | 4 |
| `Average Exchange Rate` | Decimal |  | Ortalama kur | 5 |
| `Closing Exchange Rate` | Decimal |  | Kapanış kuru | 6 |
| `Last Closing Exchange Rate` | Decimal |  | Önceki kapanış kuru | 7 |
| `Currency Exchange Rate Table` | Option |  | Kullanılacak kur tablosu (0 Yerel, 1 İş birimi) | 8 |
| `Starting Date` | Date |  | Başlangıç tarihi; FlowField, SQL'de yok, kaynağı Consolidation Process | 9 |
| `Ending Date` | Date |  | Bitiş tarihi; FlowField, SQL'de yok, kaynağı Consolidation Process | 10 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Consolidation Process Id` | [`Consolidation Process`](#consolidation-process) | Id ile eşleşir |
| `Business Unit Code` | [`Business Unit`](#business-unit) | Code ile eşleşir |

## Consolidation Log Entry

Konsolidasyonda yapılan API isteklerinin günlüğü

> Tablo numarası 1834. SQL adı: Business Central'da `[ŞİRKET ADI$Consolidation Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Consolidation Log Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | BigInteger |  | Kayıt numarası | 1 |
| `Request URI` | Blob |  | İstek adresi | 2 |
| `Response` | Blob |  | API yanıtı | 3 |
| `Status Code` | Integer |  | Durum kodu | 4 |
| `Request URI Preview` | Text | 50 | İstek adresinin önizlemesi | 5 |
