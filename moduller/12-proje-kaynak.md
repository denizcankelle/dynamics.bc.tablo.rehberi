# Proje ve Kaynak Modülü

[← Ana sayfa](../README.md) · 53 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Job`](#job) | Proje kartı (ekranda Project, eski adı Job) | 109 |
| [`Job Task`](#job-task) | Proje görevleri | 79 |
| [`Job Task Dimension`](#job-task-dimension) | Proje görevlerinin boyutları | 5 |
| [`Job Planning Line`](#job-planning-line) | Proje planlama satırları (bütçe ve faturalanacak) | 102 |
| [`Job Planning Line Invoice`](#job-planning-line-invoice) | Proje planlama satırlarının faturaları | 12 |
| [`Job Ledger Entry`](#job-ledger-entry) | Proje hareketleri (kullanım ve satış) | 85 |
| [`Job Journal Line`](#job-journal-line) | Kaydedilmemiş proje günlüğü satırları | 97 |
| [`Job Journal Batch`](#job-journal-batch) | Proje günlüğü grupları | 8 |
| [`Job Journal Template`](#job-journal-template) | Proje günlüğü şablonları | 15 |
| [`Job Register`](#job-register) | Proje kayıt defteri | 8 |
| [`Job Posting Group`](#job-posting-group) | Proje muhasebe grupları | 16 |
| [`Job Usage Link`](#job-usage-link) | Planlama satırı ile proje hareketinin bağı | 5 |
| [`Job WIP Method`](#job-wip-method) | Devam eden iş hesaplama yöntemleri | 9 |
| [`Job WIP Entry`](#job-wip-entry) | Hesaplanan devam eden iş kayıtları | 23 |
| [`Job WIP G/L Entry`](#job-wip-gl-entry) | Muhasebeleşen devam eden iş kayıtları | 29 |
| [`Job WIP Total`](#job-wip-total) | Devam eden iş toplamları | 21 |
| [`Job Archive`](#job-archive) | Arşivlenen proje sürümleri | 97 |
| [`Job Task Archive`](#job-task-archive) | Arşivlenen proje görevleri | 75 |
| [`Job Planning Line Archive`](#job-planning-line-archive) | Arşivlenen proje planlama satırları | 103 |
| [`Jobs Setup`](#jobs-setup) | Proje kurulumu (tek satır) | 16 |
| [`Resource`](#resource) | Kaynak kartı (kişi veya makine) | 68 |
| [`Resource Group`](#resource-group) | Kaynak grupları | 18 |
| [`Res. Ledger Entry`](#res-ledger-entry) | Kaynak hareketleri | 45 |
| [`Res. Journal Line`](#res-journal-line) | Kaydedilmemiş kaynak günlüğü satırları | 49 |
| [`Res. Capacity Entry`](#res-capacity-entry) | Kaynakların kapasite kayıtları | 5 |
| [`Resource Register`](#resource-register) | Kaynak kayıt defteri | 8 |
| [`Resource Unit of Measure`](#resource-unit-of-measure) | Kaynağın ölçü birimleri | 5 |
| [`Resources Setup`](#resources-setup) | Kaynak kurulumu (tek satır) | 7 |
| [`Work Type`](#work-type) | İş türleri (mesai, fazla mesai vb.) | 3 |
| [`Time Sheet Header`](#time-sheet-header) | Zaman çizelgesi başlıkları | 28 |
| [`Time Sheet Line`](#time-sheet-line) | Zaman çizelgesi satırları | 23 |
| [`Time Sheet Detail`](#time-sheet-detail) | Zaman çizelgesinin günlük saatleri | 19 |
| [`Time Sheet Posting Entry`](#time-sheet-posting-entry) | Zaman çizelgesinden kaydedilen saatler | 8 |
| [`Time Sheet Header Archive`](#time-sheet-header-archive) | Arşivlenen zaman çizelgesi başlıkları | 16 |
| [`Time Sheet Line Archive`](#time-sheet-line-archive) | Arşivlenen zaman çizelgesi satırları | 21 |
| [`Job Assigned Resource`](#job-assigned-resource) | Projeye atanan kaynaklar | 4 |
| [`Job Assigned Resource Archive`](#job-assigned-resource-archive) | Arşivlenen projeye atanan kaynaklar | 5 |
| [`Job WIP Warning`](#job-wip-warning) | Devam eden iş hesabının uyarıları | 5 |
| [`Job Entry No.`](#job-entry-no) | Proje hareketlerinin son numarası | 2 |
| [`Job Journal Quantity`](#job-journal-quantity) | Proje günlüğü mutabakatında ölçü birimine göre miktarlar | 5 |
| [`Job Planning Line - Calendar`](#job-planning-line---calendar) | Planlama satırı için gönderilen takvim davetleri | 9 |
| [`Job Resource Price`](#job-resource-price) | Eski fiyat yapısında projeye özel kaynak fiyatları | 12 |
| [`Job Item Price`](#job-item-price) | Eski fiyat yapısında projeye özel stok fiyatları | 12 |
| [`Job G/L Account Price`](#job-gl-account-price) | Eski fiyat yapısında projeye özel hesap fiyatları | 9 |
| [`Res. Journal Batch`](#res-journal-batch) | Kaynak günlüğü grupları | 8 |
| [`Res. Journal Template`](#res-journal-template) | Kaynak günlüğü şablonları | 15 |
| [`Resource Cost`](#resource-cost) | Eski fiyat yapısında kaynak maliyetleri | 6 |
| [`Resource Price`](#resource-price) | Eski fiyat yapısında kaynak fiyatları | 5 |
| [`Resource Price Change`](#resource-price-change) | Toplu kaynak fiyatı değişikliği satırları | 6 |
| [`Time Sheet Comment Line`](#time-sheet-comment-line) | Zaman çizelgesi yorumları | 6 |
| [`Time Sheet Detail Archive`](#time-sheet-detail-archive) | Arşivlenen zaman çizelgesinin günlük saatleri | 18 |
| [`Time Sheet Cmt. Line Archive`](#time-sheet-cmt-line-archive) | Arşivlenen zaman çizelgesi yorumları | 6 |
| [`User Time Register`](#user-time-register) | Kullanıcıların günlük program kullanım süresi | 3 |

## Job

Proje kartı (ekranda Project, eski adı Job)

> Tablo numarası 167. SQL adı: Business Central'da `[ŞİRKET ADI$Job$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job]`.

> Ekranda adı Project olarak görünür, tablo ve alan adları Job olarak kalmıştır.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Proje numarası | 1 |
| `Search Description` | Code | 100 | Arama açıklaması | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 5 |
| `Creation Date` | Date |  | Oluşturma tarihi | 12 |
| `Starting Date` | Date |  | Başlangıç tarihi | 13 |
| `Ending Date` | Date |  | Bitiş tarihi | 14 |
| `Status` | Enum |  | Proje durumu (0 Planlama, 1 Teklif, 2 Açık, 3 Tamamlandı) | 19 |
| `Person Responsible` | Code | 20 | Sorumlu kişi | 20 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 21 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 22 |
| `Job Posting Group` | Code | 20 | Proje muhasebe grubu | 23 |
| `Blocked` | Enum |  | Bloke (0 boş, 1 Kayıt, 2 Hepsi) | 24 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 29 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 30 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 31 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 32 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 35 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 36 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Scheduled Res. Qty.` | Decimal |  | Planlanan kaynak miktarı; FlowField, SQL'de yok, kaynağı Job Planning Line | 49 |
| `Resource Filter` | Code | 20 | Kaynak süzgeci; FlowFilter, SQL'de yok | 50 |
| `Posting Date Filter` | Date |  | Kayıt (muhasebeleştirme) tarihi süzgeci; FlowFilter, SQL'de yok | 51 |
| `Resource Gr. Filter` | Code | 20 | Kaynak grubu süzgeci; FlowFilter, SQL'de yok | 55 |
| `Scheduled Res. Gr. Qty.` | Decimal |  | Planlanan kaynak grubu miktarı; FlowField, SQL'de yok, kaynağı Job Planning Line | 56 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 58 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 59 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 60 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 61 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 63 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 64 |
| `No. Series` | Code | 20 | Numara serisi | 66 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 67 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 68 |
| `Task Billing Method` | Enum |  | Görev faturalama yöntemi (0 Tek müşteri, 1 Birden çok müşteri) | 80 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 117 |
| `Image` | Media |  | Resim (medya) | 140 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `WIP Method` | Code | 20 | Devam eden iş yöntemi | 1000 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 1001 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 1002 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 1003 |
| `Planning Date Filter` | Date |  | Planlama tarihi süzgeci; FlowFilter, SQL'de yok | 1004 |
| `Total WIP Cost Amount` | Decimal |  | Devam eden iş maliyeti toplamı; FlowField, SQL'de yok, kaynağı Job WIP Entry | 1005 |
| `Total WIP Cost G/L Amount` | Decimal |  | Muhasebedeki devam eden iş maliyeti toplamı; FlowField, SQL'de yok, kaynağı Job WIP G/L Entry | 1006 |
| `WIP Entries Exist` | Boolean |  | Devam eden iş kaydı var; FlowField, SQL'de yok, kaynağı Job WIP Entry | 1007 |
| `WIP Posting Date` | Date |  | Devam eden iş kayıt tarihi | 1008 |
| `WIP G/L Posting Date` | Date |  | Devam eden işin muhasebe kayıt tarihi; FlowField, SQL'de yok, kaynağı Job WIP G/L Entry | 1009 |
| `Invoice Currency Code` | Code | 10 | Fatura para birimi kodu | 1011 |
| `Exch. Calculation (Cost)` | Option |  | Maliyette kur hesaplama (0 Yabancı para tutarı sabit, 1 Yerel para tutarı sabit) | 1012 |
| `Exch. Calculation (Price)` | Option |  | Fiyatta kur hesaplama (0 Yabancı para tutarı sabit, 1 Yerel para tutarı sabit) | 1013 |
| `Allow Schedule/Contract Lines` | Boolean |  | Bütçe ve fatura satırına izin ver | 1014 |
| `Complete` | Boolean |  | Tamamlandı | 1015 |
| `Recog. Sales Amount` | Decimal |  | Tanınan satış tutarı; FlowField, SQL'de yok, kaynağı Job WIP Entry | 1017 |
| `Recog. Sales G/L Amount` | Decimal |  | Muhasebede tanınan satış tutarı; FlowField, SQL'de yok, kaynağı Job WIP G/L Entry | 1018 |
| `Recog. Costs Amount` | Decimal |  | Tanınan maliyet tutarı; FlowField, SQL'de yok, kaynağı Job WIP Entry | 1019 |
| `Recog. Costs G/L Amount` | Decimal |  | Muhasebede tanınan maliyet tutarı; FlowField, SQL'de yok, kaynağı Job WIP G/L Entry | 1020 |
| `Total WIP Sales Amount` | Decimal |  | Devam eden iş satışı toplamı; FlowField, SQL'de yok, kaynağı Job WIP Entry | 1021 |
| `Total WIP Sales G/L Amount` | Decimal |  | Muhasebedeki devam eden iş satışı toplamı; FlowField, SQL'de yok, kaynağı Job WIP G/L Entry | 1022 |
| `WIP Completion Calculated` | Boolean |  | Devam eden iş tamamlama hesabı yapıldı; FlowField, SQL'de yok, kaynağı Job WIP Entry | 1023 |
| `Next Invoice Date` | Date |  | Sonraki fatura tarihi; FlowField, SQL'de yok, kaynağı Job Planning Line | 1024 |
| `Apply Usage Link` | Boolean |  | Kullanım bağını uygula | 1025 |
| `WIP Warnings` | Boolean |  | Devam eden iş uyarısı var; FlowField, SQL'de yok, kaynağı Job WIP Warning | 1026 |
| `WIP Posting Method` | Option |  | Devam eden iş kayıt yöntemi (0 Proje bazında, 1 Proje hareketi bazında) | 1027 |
| `Applied Costs G/L Amount` | Decimal |  | Muhasebeye uygulanan maliyet tutarı; FlowField, SQL'de yok, kaynağı Job WIP G/L Entry | 1028 |
| `Applied Sales G/L Amount` | Decimal |  | Muhasebeye uygulanan satış tutarı; FlowField, SQL'de yok, kaynağı Job WIP G/L Entry | 1029 |
| `Calc. Recog. Sales Amount` | Decimal |  | Hesaplanan tanınan satış tutarı; FlowField, SQL'de yok, kaynağı Job Task | 1030 |
| `Calc. Recog. Costs Amount` | Decimal |  | Hesaplanan tanınan maliyet tutarı; FlowField, SQL'de yok, kaynağı Job Task | 1031 |
| `Calc. Recog. Sales G/L Amount` | Decimal |  | Hesaplanan ve muhasebeye tanınan satış tutarı; FlowField, SQL'de yok, kaynağı Job Task | 1032 |
| `Calc. Recog. Costs G/L Amount` | Decimal |  | Hesaplanan ve muhasebeye tanınan maliyet tutarı; FlowField, SQL'de yok, kaynağı Job Task | 1033 |
| `WIP Completion Posted` | Boolean |  | Devam eden iş tamamlama kaydı yapıldı; FlowField, SQL'de yok, kaynağı Job WIP G/L Entry | 1034 |
| `Over Budget` | Boolean |  | Bütçe aşıldı | 1035 |
| `Project Manager` | Code | 50 | Proje yöneticisi | 1036 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2000 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 2001 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 2002 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 2003 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 2004 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 2005 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 2006 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 2007 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 2008 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 2009 |
| `Sell-to Phone No.` | Text | 30 | Sipariş müşterisi: telefon | 2010 |
| `Sell-to E-Mail` | Text | 80 | Sipariş müşterisi: e-posta | 2011 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 2012 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 3000 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 3001 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 3002 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 3003 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 3004 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 3005 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 3006 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 3007 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 3008 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 3009 |
| `No. of Archived Versions` | Integer |  | Arşivlenen sürüm sayısı; FlowField, SQL'de yok, kaynağı Job Archive | 3997 |
| `External Document No.` | Code | 35 | Dış belge numarası | 4000 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 4001 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 4002 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 4003 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Cost Calculation Method` | Enum |  | Maliyet hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7001 |
| `Completely Picked` | Boolean |  | Tamamı toplandı; FlowField, SQL'de yok, kaynağı Job Planning Line | 7300 |
| `Resource (Total CO2e)` | Decimal |  | Kaynak satırlarının toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6210 |
| `Item (Total CO2e)` | Decimal |  | Stok satırlarının toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6211 |
| `G/L Account (Total CO2e)` | Decimal |  | Ana hesap satırlarının toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6212 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6213 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Person Responsible` | [`Resource`](#resource) | No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Bill-to Country/Region Code = '' iken |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Bill-to Country/Region Code = '' iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Invoice Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Project Manager` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |

## Job Task

Proje görevleri

> Tablo numarası 1001. SQL adı: Business Central'da `[ŞİRKET ADI$Job Task$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Task]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Birincil anahtar:** `Job No.`, `Job Task No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Job Task Type` | Enum |  | Görev türü (0 Kayıt, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 4 |
| `WIP-Total` | Option |  | Devam eden iş toplamı (0 boş, 1 Toplam, 2 Hariç) | 6 |
| `Job Posting Group` | Code | 20 | Proje muhasebe grubu | 7 |
| `WIP Method` | Code | 20 | Devam eden iş yöntemi | 9 |
| `Schedule (Total Cost)` | Decimal |  | Bütçe toplam maliyeti; FlowField, SQL'de yok, kaynağı Job Planning Line | 10 |
| `Schedule (Total Price)` | Decimal |  | Bütçe toplam fiyatı; FlowField, SQL'de yok, kaynağı Job Planning Line | 11 |
| `Usage (Total Cost)` | Decimal |  | Gerçekleşen toplam maliyet; FlowField, SQL'de yok, kaynağı Job Ledger Entry | 12 |
| `Usage (Total Price)` | Decimal |  | Gerçekleşen toplam fiyat; FlowField, SQL'de yok, kaynağı Job Ledger Entry | 13 |
| `Contract (Total Cost)` | Decimal |  | Faturalanabilir toplam maliyet; FlowField, SQL'de yok, kaynağı Job Planning Line | 14 |
| `Contract (Total Price)` | Decimal |  | Faturalanabilir toplam fiyat; FlowField, SQL'de yok, kaynağı Job Planning Line | 15 |
| `Contract (Invoiced Price)` | Decimal |  | Faturalanan fiyat; FlowField, SQL'de yok, kaynağı Job Ledger Entry | 16 |
| `Contract (Invoiced Cost)` | Decimal |  | Faturalanan maliyet; FlowField, SQL'de yok, kaynağı Job Ledger Entry | 17 |
| `Posting Date Filter` | Date |  | Kayıt (muhasebeleştirme) tarihi süzgeci; FlowFilter, SQL'de yok | 19 |
| `Planning Date Filter` | Date |  | Planlama tarihi süzgeci; FlowFilter, SQL'de yok | 20 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 21 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 22 |
| `No. of Blank Lines` | Integer |  | Raporda önce bırakılacak boş satır sayısı | 23 |
| `Indentation` | Integer |  | Girinti düzeyi | 24 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 30 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 31 |
| `Recognized Sales Amount` | Decimal |  | Tanınan satış tutarı | 34 |
| `Recognized Costs Amount` | Decimal |  | Tanınan maliyet tutarı | 37 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Recognized Sales G/L Amount` | Decimal |  | Muhasebede tanınan satış tutarı | 56 |
| `Recognized Costs G/L Amount` | Decimal |  | Muhasebede tanınan maliyet tutarı | 57 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 60 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 61 |
| `Outstanding Orders` | Decimal |  | Açık sipariş tutarı; FlowField, SQL'de yok, kaynağı Purchase Line | 62 |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Alınıp faturalanmayan tutar; FlowField, SQL'de yok, kaynağı Purchase Line | 63 |
| `Remaining (Total Cost)` | Decimal |  | Kalan toplam maliyet; FlowField, SQL'de yok, kaynağı Job Planning Line | 64 |
| `Remaining (Total Price)` | Decimal |  | Kalan toplam fiyat; FlowField, SQL'de yok, kaynağı Job Planning Line | 65 |
| `Start Date` | Date |  | Başlangıç tarihi; FlowField, SQL'de yok, kaynağı Job Planning Line | 66 |
| `End Date` | Date |  | Bitiş tarihi; FlowField, SQL'de yok, kaynağı Job Planning Line | 67 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 70 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 71 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 72 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 73 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 74 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 75 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 76 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 77 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 78 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 79 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 80 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 90 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 91 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 92 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 93 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 94 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 95 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 96 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 97 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 98 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 99 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 100 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 110 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 111 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 112 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 113 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 114 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 115 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 116 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 117 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 118 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 119 |
| `External Document No.` | Code | 35 | Dış belge numarası | 130 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 131 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 132 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 133 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 134 |
| `Invoice Currency Code` | Code | 10 | Fatura para birimi kodu | 140 |
| `Resource (Total CO2e)` | Decimal |  | Kaynak satırlarının toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6210 |
| `Item (Total CO2e)` | Decimal |  | Stok satırlarının toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6211 |
| `G/L Account (Total CO2e)` | Decimal |  | Ana hesap satırlarının toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6212 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı Sustainability Value Entry; Sustainability eklentisi | 6213 |
| `Coupled to FS` | Boolean |  | Field Service kaydıyla eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record; Field Service Integration eklentisi | 12000 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Code ile eşleşir |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Code ile eşleşir |
| `Totaling` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Bill-to Country/Region Code = '' iken |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Bill-to Country/Region Code = '' iken |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Bill-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Invoice Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Job Task Dimension

Proje görevlerinin boyutları

> Tablo numarası 1002. SQL adı: Business Central'da `[ŞİRKET ADI$Job Task Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Task Dimension]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Dimension Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Dimension Code` | Code | 20 | Boyut kodu | 3 |
| `Dimension Value Code` | Code | 20 | Boyut değeri kodu | 4 |
| `Multiple Selection Action` | Option |  | Toplu seçim işlemi (0 boş, 1 Değiştir, 2 Silme) | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job Task`](#job-task) | Job No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Dimension Code` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Dimension Value Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Dimension Code = Dimension Code |

## Job Planning Line

Proje planlama satırları (bütçe ve faturalanacak)

> Tablo numarası 1003. SQL adı: Business Central'da `[ŞİRKET ADI$Job Planning Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Planning Line]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 1 |
| `Job No.` | Code | 20 | Proje numarası | 2 |
| `Planning Date` | Date |  | Planlama tarihi | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Type` | Enum |  | Tür (0 Kaynak, 1 Stok, 2 Ana hesap, 3 Metin) | 5 |
| `No.` | Code | 20 | Numara | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Quantity` | Decimal |  | Miktar | 9 |
| `Direct Unit Cost (LCY)` | Decimal |  | Doğrudan birim maliyet (alış fiyatı), yerel para biriminde | 11 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 12 |
| `Total Cost (LCY)` | Decimal |  | Toplam maliyet, yerel para biriminde | 13 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 14 |
| `Total Price (LCY)` | Decimal |  | Toplam fiyat, yerel para biriminde | 15 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 16 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 17 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 18 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 19 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 20 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 29 |
| `User ID` | Code | 50 | Kullanıcı | 30 |
| `Work Type Code` | Code | 10 | İş türü kodu | 32 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 33 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 79 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 80 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 81 |
| `Document Date` | Date |  | Belge tarihi | 83 |
| `Planning Due Date` | Date |  | Planlanan vade tarihi | 84 |
| `Qty. to Assemble` | Decimal |  | Montajı yapılacak miktar | 900 |
| `Qty. to Assemble (Base)` | Decimal |  | Montajı yapılacak miktar (temel birimde) | 901 |
| `Assemble to Order` | Boolean |  | Siparişe montaj | 902 |
| `BOM Item No.` | Code | 20 | Bağlı ürün ağacı stok numarası | 903 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 904 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1000 |
| `Line Amount (LCY)` | Decimal |  | Satır tutarı, yerel para biriminde | 1001 |
| `Unit Cost` | Decimal |  | Birim maliyet | 1002 |
| `Total Cost` | Decimal |  | Toplam maliyet | 1003 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 1004 |
| `Total Price` | Decimal |  | Toplam fiyat | 1005 |
| `Line Amount` | Decimal |  | Satır tutarı | 1006 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 1007 |
| `Line Discount Amount (LCY)` | Decimal |  | Satır iskontosu tutarı, yerel para biriminde | 1008 |
| `Cost Factor` | Decimal |  | Maliyet çarpanı | 1015 |
| `Serial No.` | Code | 50 | Seri numarası | 1019 |
| `Lot No.` | Code | 50 | Lot numarası | 1020 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 1021 |
| `Line Type` | Enum |  | Satır türü (0 Bütçe, 1 Faturalanabilir, 2 Bütçe ve faturalanabilir) | 1022 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 1023 |
| `Currency Date` | Date |  | Kur tarihi | 1024 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 1025 |
| `Schedule Line` | Boolean |  | Bütçe satırı | 1026 |
| `Contract Line` | Boolean |  | Faturalanabilir satır | 1027 |
| `Job Contract Entry No.` | Integer |  | Proje sözleşme kaydı numarası | 1030 |
| `Invoiced Amount (LCY)` | Decimal |  | Faturalanan tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Job Planning Line Invoice | 1035 |
| `Invoiced Cost Amount (LCY)` | Decimal |  | Faturalanan maliyet tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Job Planning Line Invoice | 1036 |
| `VAT Unit Price` | Decimal |  | KDV'li birim fiyat | 1037 |
| `VAT Line Discount Amount` | Decimal |  | KDV'li satır iskontosu tutarı | 1038 |
| `VAT Line Amount` | Decimal |  | KDV'li satır tutarı | 1039 |
| `VAT %` | Decimal |  | KDV oranı (%) | 1041 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 1042 |
| `Job Ledger Entry No.` | Integer |  | Proje hareketi numarası | 1043 |
| `Status` | Enum |  | Durum (0 Planlama, 1 Teklif, 2 Sipariş, 3 Tamamlandı) | 1048 |
| `Ledger Entry Type` | Enum |  | Hareket kaynağı (0 boş, 1 Kaynak, 2 Stok, 3 Ana hesap) | 1050 |
| `Ledger Entry No.` | Integer |  | Hareket numarası | 1051 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 1052 |
| `Usage Link` | Boolean |  | Kullanıma bağlı | 1053 |
| `Remaining Qty.` | Decimal |  | Kalan miktar | 1060 |
| `Remaining Qty. (Base)` | Decimal |  | Kalan miktar (temel birimde) | 1061 |
| `Remaining Total Cost` | Decimal |  | Kalan toplam maliyet | 1062 |
| `Remaining Total Cost (LCY)` | Decimal |  | Kalan toplam maliyet, yerel para biriminde | 1063 |
| `Remaining Line Amount` | Decimal |  | Kalan satır tutarı | 1064 |
| `Remaining Line Amount (LCY)` | Decimal |  | Kalan satır tutarı, yerel para biriminde | 1065 |
| `Qty. Posted` | Decimal |  | Kaydedilen miktar | 1070 |
| `Qty. to Transfer to Journal` | Decimal |  | Günlüğe aktarılacak miktar | 1071 |
| `Posted Total Cost` | Decimal |  | Kaydedilen toplam maliyet | 1072 |
| `Posted Total Cost (LCY)` | Decimal |  | Kaydedilen toplam maliyet, yerel para biriminde | 1073 |
| `Posted Line Amount` | Decimal |  | Kaydedilen satır tutarı | 1074 |
| `Posted Line Amount (LCY)` | Decimal |  | Kaydedilen satır tutarı, yerel para biriminde | 1075 |
| `Qty. Transferred to Invoice` | Decimal |  | Faturaya aktarılan miktar; FlowField, SQL'de yok, kaynağı Job Planning Line Invoice | 1080 |
| `Qty. to Transfer to Invoice` | Decimal |  | Faturaya aktarılacak miktar | 1081 |
| `Qty. Invoiced` | Decimal |  | Faturalanan miktar; FlowField, SQL'de yok, kaynağı Job Planning Line Invoice | 1090 |
| `Qty. to Invoice` | Decimal |  | Faturalanacak miktar | 1091 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 1100 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 1101 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 1102 |
| `Planned` | Boolean |  | Planlandı | 1103 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5410 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Planned Delivery Date` | Date |  | Planlanan teslim tarihi | 5794 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Cost Calculation Method` | Enum |  | Maliyet hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7001 |
| `Pick Qty.` | Decimal |  | Toplama miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 7300 |
| `Qty. Picked` | Decimal |  | Toplanan miktar | 7301 |
| `Qty. Picked (Base)` | Decimal |  | Toplanan miktar (temel birimde) | 7302 |
| `Completely Picked` | Boolean |  | Tamamı toplandı | 7303 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 7304 |
| `Qty. on Journal` | Decimal |  | Günlükteki miktar; FlowField, SQL'de yok, kaynağı Job Journal Line | 7305 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 5900 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `No.` | [`Resource`](#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = Text iken |
| `Resource Group No.` | [`Resource Group`](#resource-group) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `BOM Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Attached to Line No.` | [`Job Planning Line`](#job-planning-line) | Line No. ile eşleşir; Job No. = Job No.; Job Task No. = Job Task No. |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Entry No. ile eşleşir |
| `Ledger Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Entry No. ile eşleşir; Ledger Entry Type = Resource iken |
| `Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir; Ledger Entry Type = Item iken |
| `Ledger Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir; Ledger Entry Type = G/L Account iken |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |

## Job Planning Line Invoice

Proje planlama satırlarının faturaları

> Tablo numarası 1022. SQL adı: Business Central'da `[ŞİRKET ADI$Job Planning Line Invoice$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Planning Line Invoice]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Job Planning Line No.`, `Document Type`, `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 3 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Fatura, 2 Alacak dekontu, 3 Kaydedilmiş fatura, 4 Kaydedilmiş alacak dekontu) | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Line No.` | Integer |  | Satır numarası | 6 |
| `Quantity Transferred` | Decimal |  | Aktarılan miktar | 7 |
| `Transferred Date` | Date |  | Aktarma tarihi | 8 |
| `Invoiced Date` | Date |  | Fatura tarihi | 9 |
| `Invoiced Amount (LCY)` | Decimal |  | Faturalanan tutar, yerel para biriminde | 10 |
| `Invoiced Cost Amount (LCY)` | Decimal |  | Faturalanan maliyet tutarı, yerel para biriminde | 11 |
| `Job Ledger Entry No.` | Integer |  | Proje hareketi numarası | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Job Planning Line No.` | [`Job Planning Line`](#job-planning-line) | Line No. ile eşleşir; Job No. = Job No.; Job Task No. = Job Task No. |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Entry No. ile eşleşir |

## Job Ledger Entry

Proje hareketleri (kullanım ve satış)

> Tablo numarası 169. SQL adı: Business Central'da `[ŞİRKET ADI$Job Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Ledger Entry]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Job No.` | Code | 20 | Proje numarası | 2 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Type` | Enum |  | Tür (0 Kaynak, 1 Stok, 2 Ana hesap) | 5 |
| `No.` | Code | 20 | Numara | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Quantity` | Decimal |  | Miktar | 9 |
| `Direct Unit Cost (LCY)` | Decimal |  | Doğrudan birim maliyet (alış fiyatı), yerel para biriminde | 11 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 12 |
| `Total Cost (LCY)` | Decimal |  | Toplam maliyet, yerel para biriminde | 13 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 14 |
| `Total Price (LCY)` | Decimal |  | Toplam fiyat, yerel para biriminde | 15 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 16 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 17 |
| `Job Register No.` | Integer |  | Proje kayıt defteri numarası | 19 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 20 |
| `Job Posting Group` | Code | 20 | Proje muhasebe grubu | 29 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 30 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 31 |
| `Work Type Code` | Code | 10 | İş türü kodu | 32 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 33 |
| `User ID` | Code | 50 | Kullanıcı | 37 |
| `Source Code` | Code | 10 | Kaynak kodu | 38 |
| `Shpt. Method Code` | Code | 10 | Teslim şekli kodu | 40 |
| `Amt. to Post to G/L` | Decimal |  | Muhasebeleşecek tutar | 60 |
| `Amt. Posted to G/L` | Decimal |  | Muhasebeleşen tutar | 61 |
| `Entry Type` | Enum |  | Hareket türü (0 Kullanım, 1 Satış) | 64 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 75 |
| `Reason Code` | Code | 10 | Neden kodu | 76 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 77 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 78 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 79 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 80 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 81 |
| `Entry/Exit Point` | Code | 10 | Giriş/çıkış noktası | 82 |
| `Document Date` | Date |  | Belge tarihi | 83 |
| `External Document No.` | Code | 35 | Dış belge numarası | 84 |
| `Area` | Code | 10 | Alan (Intrastat) | 85 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 86 |
| `No. Series` | Code | 20 | Numara serisi | 87 |
| `Additional-Currency Total Cost` | Decimal |  | Toplam maliyet, ek raporlama para biriminde | 88 |
| `Add.-Currency Total Price` | Decimal |  | Toplam fiyat, ek raporlama para biriminde | 89 |
| `Add.-Currency Line Amount` | Decimal |  | Satır tutarı, ek raporlama para biriminde | 94 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1000 |
| `Line Amount (LCY)` | Decimal |  | Satır tutarı, yerel para biriminde | 1001 |
| `Unit Cost` | Decimal |  | Birim maliyet | 1002 |
| `Total Cost` | Decimal |  | Toplam maliyet | 1003 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 1004 |
| `Total Price` | Decimal |  | Toplam fiyat | 1005 |
| `Line Amount` | Decimal |  | Satır tutarı | 1006 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 1007 |
| `Line Discount Amount (LCY)` | Decimal |  | Satır iskontosu tutarı, yerel para biriminde | 1008 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 1009 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 1010 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 1016 |
| `Ledger Entry Type` | Enum |  | Hareket kaynağı (0 boş, 1 Kaynak, 2 Stok, 3 Ana hesap) | 1017 |
| `Ledger Entry No.` | Integer |  | Hareket numarası | 1018 |
| `Serial No.` | Code | 50 | Seri numarası | 1019 |
| `Lot No.` | Code | 50 | Lot numarası | 1020 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 1021 |
| `Line Type` | Enum |  | Satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 1022 |
| `Original Unit Cost (LCY)` | Decimal |  | İlk birim maliyet, yerel para biriminde | 1023 |
| `Original Total Cost (LCY)` | Decimal |  | İlk toplam maliyet, yerel para biriminde | 1024 |
| `Original Unit Cost` | Decimal |  | İlk birim maliyet | 1025 |
| `Original Total Cost` | Decimal |  | İlk toplam maliyet | 1026 |
| `Original Total Cost (ACY)` | Decimal |  | İlk toplam maliyet, ek raporlama para biriminde | 1027 |
| `Adjusted` | Boolean |  | Düzeltildi | 1028 |
| `DateTime Adjusted` | DateTime |  | Düzeltme zamanı | 1029 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5405 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 5900 |
| `Posted Service Shipment No.` | Code | 20 | Kaydedilmiş servis sevkiyatı numarası | 5901 |
| `Expense Report No.` | Code | 20 | Masraf raporu numarası; Expense Agent eklentisi | 6900 |
| `Expense Report Line No.` | Integer |  | Masraf raporu satır numarası; Expense Agent eklentisi | 6901 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `No.` | [`Resource`](#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Resource Group No.` | [`Resource Group`](#resource-group) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Job Register No.` | [`Job Register`](#job-register) | No. ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Job Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ledger Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Entry No. ile eşleşir; Ledger Entry Type = Resource iken |
| `Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir; Ledger Entry Type = Item iken |
| `Ledger Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir; Ledger Entry Type = G/L Account iken |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Expense Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | No. ile eşleşir |
| `Expense Report Line No.` | [`Posted Expense Report Line`](28-masraf.md#posted-expense-report-line) | Line No. ile eşleşir; Document No. = Expense Report No. |

## Job Journal Line

Kaydedilmemiş proje günlüğü satırları

> Tablo numarası 210. SQL adı: Business Central'da `[ŞİRKET ADI$Job Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Journal Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Job No.` | Code | 20 | Proje numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Type` | Enum |  | Tür (0 Kaynak, 1 Stok, 2 Ana hesap) | 6 |
| `No.` | Code | 20 | Numara | 8 |
| `Description` | Text | 100 | Açıklama | 9 |
| `Quantity` | Decimal |  | Miktar | 10 |
| `Direct Unit Cost (LCY)` | Decimal |  | Doğrudan birim maliyet (alış fiyatı), yerel para biriminde | 12 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 13 |
| `Total Cost (LCY)` | Decimal |  | Toplam maliyet, yerel para biriminde | 14 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 15 |
| `Total Price (LCY)` | Decimal |  | Toplam fiyat, yerel para biriminde | 16 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 17 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 18 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 19 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 20 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 21 |
| `Chargeable` | Boolean |  | Ücretlendirilir | 22 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 30 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 31 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 32 |
| `Work Type Code` | Code | 10 | İş türü kodu | 33 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 34 |
| `Applies-to Entry` | Integer |  | Kapattığı giriş hareketinin numarası | 37 |
| `Shpt. Method Code` | Code | 10 | Teslim şekli kodu | 40 |
| `Entry Type` | Enum |  | Hareket türü (0 Kullanım, 1 Satış) | 61 |
| `Source Code` | Code | 10 | Kaynak kodu | 62 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 73 |
| `Reason Code` | Code | 10 | Neden kodu | 74 |
| `Recurring Method` | Option |  | Yineleme yöntemi (0 boş, 1 Sabit, 2 Değişken) | 75 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 76 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 77 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 79 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 80 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 81 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 82 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 83 |
| `Entry/Exit Point` | Code | 10 | Giriş/çıkış noktası | 86 |
| `Document Date` | Date |  | Belge tarihi | 87 |
| `External Document No.` | Code | 35 | Dış belge numarası | 88 |
| `Area` | Code | 10 | Alan (Intrastat) | 89 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 90 |
| `Serial No.` | Code | 50 | Seri numarası | 91 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 92 |
| `Source Currency Code` | Code | 10 | Kaynak para birimi kodu | 93 |
| `Source Currency Total Cost` | Decimal |  | Toplam maliyet, kaynak para biriminde | 94 |
| `Source Currency Total Price` | Decimal |  | Toplam fiyat, kaynak para biriminde | 95 |
| `Source Currency Line Amount` | Decimal |  | Satır tutarı, kaynak para biriminde | 96 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Assemble to Order` | Boolean |  | Siparişe montaj | 902 |
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 950 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 951 |
| `Time Sheet Date` | Date |  | Zaman çizelgesi tarihi | 952 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1000 |
| `Total Cost` | Decimal |  | Toplam maliyet | 1001 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 1002 |
| `Line Type` | Enum |  | Satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 1003 |
| `Applies-from Entry` | Integer |  | Kaynak alınan hareket numarası | 1004 |
| `Job Posting Only` | Boolean |  | Yalnızca projeye kayıt | 1005 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 1006 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 1007 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 1008 |
| `Line Amount` | Decimal |  | Satır tutarı | 1009 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 1010 |
| `Unit Cost` | Decimal |  | Birim maliyet | 1011 |
| `Line Amount (LCY)` | Decimal |  | Satır tutarı, yerel para biriminde | 1012 |
| `Line Discount Amount (LCY)` | Decimal |  | Satır iskontosu tutarı, yerel para biriminde | 1013 |
| `Total Price` | Decimal |  | Toplam fiyat | 1014 |
| `Cost Factor` | Decimal |  | Maliyet çarpanı | 1015 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 1016 |
| `Ledger Entry Type` | Enum |  | Hareket kaynağı (0 boş, 1 Kaynak, 2 Stok, 3 Ana hesap) | 1017 |
| `Ledger Entry No.` | Integer |  | Hareket numarası | 1018 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1019 |
| `Remaining Qty.` | Decimal |  | Kalan miktar | 1030 |
| `Remaining Qty. (Base)` | Decimal |  | Kalan miktar (temel birimde) | 1031 |
| `Qty. to Transfer to Invoice` | Decimal |  | Faturaya aktarılacak miktar | 1081 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5410 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 5468 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Cost Calculation Method` | Enum |  | Maliyet hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7001 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 5900 |
| `Posted Service Shipment No.` | Code | 20 | Kaydedilmiş servis sevkiyatı numarası | 5901 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |
| `Expense Report No.` | Code | 20 | Masraf raporu numarası; Expense Agent eklentisi | 6900 |
| `Expense Report Line No.` | Integer |  | Masraf raporu satır numarası; Expense Agent eklentisi | 6901 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Job Journal Template`](#job-journal-template) | Name ile eşleşir |
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `No.` | [`Resource`](#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Resource Group No.` | [`Resource Group`](#resource-group) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Posting Group` | [`Inventory Posting Group`](08-stok.md#inventory-posting-group) | Code ile eşleşir; Type = Item iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Journal Batch Name` | [`Job Journal Batch`](#job-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | No. ile eşleşir |
| `Time Sheet Line No.` | [`Time Sheet Line`](#time-sheet-line) | Line No. ile eşleşir; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](#time-sheet-detail) | Date ile eşleşir; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Ledger Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Entry No. ile eşleşir; Ledger Entry Type = Resource iken |
| `Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir; Ledger Entry Type = Item iken |
| `Ledger Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir; Ledger Entry Type = G/L Account iken |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Expense Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | No. ile eşleşir |
| `Expense Report Line No.` | [`Posted Expense Report Line`](28-masraf.md#posted-expense-report-line) | Line No. ile eşleşir; Document No. = Expense Report No. |

## Job Journal Batch

Proje günlüğü grupları

> Tablo numarası 237. SQL adı: Business Central'da `[ŞİRKET ADI$Job Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Journal Batch]`.

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Reason Code` | Code | 10 | Neden kodu | 4 |
| `No. Series` | Code | 20 | Numara serisi | 5 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 6 |
| `Recurring` | Boolean |  | Yinelenen; FlowField, SQL'de yok, kaynağı Job Journal Template | 22 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Job Journal Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Job Journal Template`](#job-journal-template) | Name ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Job Journal Template

Proje günlüğü şablonları

> Tablo numarası 209. SQL adı: Business Central'da `[ŞİRKET ADI$Job Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Journal Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Test Report ID` | Integer |  | Deneme raporu numarası | 5 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `Posting Report ID` | Integer |  | Kayıt raporu numarası | 7 |
| `Force Posting Report` | Boolean |  | Kayıt raporunu zorunlu yazdır | 8 |
| `Source Code` | Code | 10 | Kaynak kodu | 10 |
| `Reason Code` | Code | 10 | Neden kodu | 11 |
| `Recurring` | Boolean |  | Yinelenen | 12 |
| `Test Report Caption` | Text | 250 | Deneme raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 13 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 14 |
| `Posting Report Caption` | Text | 250 | Kayıt raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 15 |
| `No. Series` | Code | 20 | Numara serisi | 16 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 17 |
| `Increment Batch Name` | Boolean |  | Grup adını artır | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Job Register

Proje kayıt defteri

> Tablo numarası 241. SQL adı: Business Central'da `[ŞİRKET ADI$Job Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Register]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `From Entry No.` | Integer |  | İlk kayıt numarası | 2 |
| `To Entry No.` | Integer |  | Son kayıt numarası | 3 |
| `Creation Date` | Date |  | Oluşturma tarihi | 4 |
| `Source Code` | Code | 10 | Kaynak kodu | 5 |
| `User ID` | Code | 50 | Kullanıcı | 6 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 7 |
| `Creation Time` | Time |  | Oluşturma saati | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `From Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Entry No. ile eşleşir |
| `To Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Job Posting Group

Proje muhasebe grupları

> Tablo numarası 208. SQL adı: Business Central'da `[ŞİRKET ADI$Job Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `WIP Costs Account` | Code | 20 | Devam eden iş maliyeti hesabı | 2 |
| `WIP Accrued Costs Account` | Code | 20 | Tahakkuk eden devam eden iş maliyeti hesabı | 3 |
| `Job Costs Applied Account` | Code | 20 | Uygulanan proje maliyeti hesabı | 4 |
| `Job Costs Adjustment Account` | Code | 20 | Proje maliyeti düzeltme hesabı | 5 |
| `G/L Expense Acc. (Contract)` | Code | 20 | Sözleşme gider hesabı | 6 |
| `Job Sales Adjustment Account` | Code | 20 | Proje satışı düzeltme hesabı | 7 |
| `WIP Accrued Sales Account` | Code | 20 | Tahakkuk eden devam eden iş satışı hesabı | 8 |
| `WIP Invoiced Sales Account` | Code | 20 | Faturalanan devam eden iş satışı hesabı | 9 |
| `Job Sales Applied Account` | Code | 20 | Uygulanan proje satışı hesabı | 10 |
| `Recognized Costs Account` | Code | 20 | Tanınan maliyet hesabı | 11 |
| `Recognized Sales Account` | Code | 20 | Tanınan satış hesabı | 12 |
| `Item Costs Applied Account` | Code | 20 | Uygulanan stok maliyeti hesabı | 13 |
| `Resource Costs Applied Account` | Code | 20 | Uygulanan kaynak maliyeti hesabı | 14 |
| `G/L Costs Applied Account` | Code | 20 | Uygulanan ana hesap maliyeti hesabı | 15 |
| `Description` | Text | 100 | Açıklama | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `WIP Costs Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `WIP Accrued Costs Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Job Costs Applied Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Job Costs Adjustment Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `G/L Expense Acc. (Contract)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Job Sales Adjustment Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `WIP Accrued Sales Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `WIP Invoiced Sales Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Job Sales Applied Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Recognized Costs Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Recognized Sales Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Item Costs Applied Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Resource Costs Applied Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `G/L Costs Applied Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Job Usage Link

Planlama satırı ile proje hareketinin bağı

> Tablo numarası 1020. SQL adı: Business Central'da `[ŞİRKET ADI$Job Usage Link$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Usage Link]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Line No.`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Entry No.` | Integer |  | Kayıt numarası | 4 |
| `External Id` | Guid |  | Dış tanımlayıcı | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Line No.` | [`Job Planning Line`](#job-planning-line) | Line No. ile eşleşir; Job No. = Job No.; Job Task No. = Job Task No. |

## Job WIP Method

Devam eden iş hesaplama yöntemleri

> Tablo numarası 1006. SQL adı: Business Central'da `[ŞİRKET ADI$Job WIP Method$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job WIP Method]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `WIP Cost` | Boolean |  | Devam eden iş maliyeti hesaplansın mı? | 3 |
| `WIP Sales` | Boolean |  | Devam eden iş satışı | 4 |
| `Recognized Costs` | Enum |  | Tanınan maliyet yöntemi (0 Tamamlanınca, 1 Satış maliyeti, 2 Maliyet değeri, 3 Sözleşme (faturalanan maliyet), 4 Kullanım maliyeti) | 5 |
| `Recognized Sales` | Enum |  | Tanınan satış yöntemi (0 Tamamlanınca, 1 Sözleşme (faturalanan fiyat), 2 Kullanım maliyeti, 3 Kullanım (toplam fiyat), 4 Tamamlanma yüzdesi, 5 Satış değeri) | 6 |
| `Valid` | Boolean |  | Geçerli | 7 |
| `System Defined` | Boolean |  | Sistemle gelen yöntem | 8 |
| `System-Defined Index` | Integer |  | Sistemle gelen yöntemin sırası | 9 |

## Job WIP Entry

Hesaplanan devam eden iş kayıtları

> Tablo numarası 1004. SQL adı: Business Central'da `[ŞİRKET ADI$Job WIP Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job WIP Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Job No.` | Code | 20 | Proje numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 4 |
| `WIP Posting Date` | Date |  | Devam eden iş kayıt tarihi | 5 |
| `WIP Entry Amount` | Decimal |  | Devam eden iş tutarı | 6 |
| `Job Posting Group` | Code | 20 | Proje muhasebe grubu | 7 |
| `Type` | Enum |  | Tür (0 Uygulanan maliyet, 1 Uygulanan satış, 2 Tanınan maliyet, 3 Tanınan satış, 4 Tahakkuk eden maliyet, 5 Tahakkuk eden satış) | 8 |
| `G/L Bal. Account No.` | Code | 20 | Karşı ana hesap numarası | 9 |
| `WIP Method Used` | Code | 20 | Kullanılan devam eden iş yöntemi | 10 |
| `Job Complete` | Boolean |  | Proje tamamlandı | 11 |
| `Job WIP Total Entry No.` | Integer |  | Devam eden iş toplamının kayıt numarası | 12 |
| `Reverse` | Boolean |  | Ters kayıt | 13 |
| `WIP Posting Method Used` | Option |  | Kullanılan kayıt yöntemi (0 Proje bazında, 1 Proje hareketi bazında) | 14 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 60 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 61 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Code ile eşleşir |
| `G/L Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `WIP Method Used` | [`Job WIP Method`](#job-wip-method) | Code ile eşleşir |
| `Job WIP Total Entry No.` | [`Job WIP Total`](#job-wip-total) | Entry No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Job WIP G/L Entry

Muhasebeleşen devam eden iş kayıtları

> Tablo numarası 1005. SQL adı: Business Central'da `[ŞİRKET ADI$Job WIP G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job WIP G_L Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Job No.` | Code | 20 | Proje numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `WIP Entry Amount` | Decimal |  | Devam eden iş tutarı | 6 |
| `Job Posting Group` | Code | 20 | Proje muhasebe grubu | 7 |
| `Type` | Enum |  | Tür (0 Uygulanan maliyet, 1 Uygulanan satış, 2 Tanınan maliyet, 3 Tanınan satış, 4 Tahakkuk eden maliyet, 5 Tahakkuk eden satış) | 8 |
| `G/L Bal. Account No.` | Code | 20 | Karşı ana hesap numarası | 9 |
| `WIP Method Used` | Code | 20 | Kullanılan devam eden iş yöntemi | 10 |
| `WIP Posting Method Used` | Option |  | Kullanılan kayıt yöntemi (0 Proje bazında, 1 Proje hareketi bazında) | 11 |
| `WIP Posting Date` | Date |  | Devam eden iş kayıt tarihi | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 14 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 15 |
| `Reverse` | Boolean |  | Ters kayıt | 16 |
| `WIP Transaction No.` | Integer |  | Devam eden iş işlem numarası | 17 |
| `Reverse Date` | Date |  | Ters kayıt tarihi | 18 |
| `Job Complete` | Boolean |  | Proje tamamlandı | 19 |
| `Job WIP Total Entry No.` | Integer |  | Devam eden iş toplamının kayıt numarası | 20 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 60 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 61 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Code ile eşleşir |
| `G/L Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `WIP Method Used` | [`Job WIP Method`](#job-wip-method) | Code ile eşleşir |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `Job WIP Total Entry No.` | [`Job WIP Total`](#job-wip-total) | Entry No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Job WIP Total

Devam eden iş toplamları

> Tablo numarası 1021. SQL adı: Business Central'da `[ŞİRKET ADI$Job WIP Total$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job WIP Total]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Job No.` | Code | 20 | Proje numarası | 2 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 3 |
| `WIP Method` | Code | 20 | Devam eden iş yöntemi | 4 |
| `WIP Posting Date` | Date |  | Devam eden iş kayıt tarihi | 5 |
| `WIP Posting Date Filter` | Text | 250 | Devam eden iş kayıt tarihi süzgeci | 6 |
| `WIP Planning Date Filter` | Text | 250 | Devam eden iş planlama tarihi süzgeci | 7 |
| `WIP Warnings` | Boolean |  | Devam eden iş uyarısı var; FlowField, SQL'de yok, kaynağı Job WIP Warning | 8 |
| `Posted to G/L` | Boolean |  | Muhasebeleşti | 9 |
| `Schedule (Total Cost)` | Decimal |  | Bütçe toplam maliyeti | 10 |
| `Schedule (Total Price)` | Decimal |  | Bütçe toplam fiyatı | 11 |
| `Usage (Total Cost)` | Decimal |  | Gerçekleşen toplam maliyet | 12 |
| `Usage (Total Price)` | Decimal |  | Gerçekleşen toplam fiyat | 13 |
| `Contract (Total Cost)` | Decimal |  | Faturalanabilir toplam maliyet | 14 |
| `Contract (Total Price)` | Decimal |  | Faturalanabilir toplam fiyat | 15 |
| `Contract (Invoiced Price)` | Decimal |  | Faturalanan fiyat | 16 |
| `Contract (Invoiced Cost)` | Decimal |  | Faturalanan maliyet | 17 |
| `Calc. Recog. Sales Amount` | Decimal |  | Hesaplanan tanınan satış tutarı | 20 |
| `Calc. Recog. Costs Amount` | Decimal |  | Hesaplanan tanınan maliyet tutarı | 21 |
| `Cost Completion %` | Decimal |  | Maliyet tamamlanma oranı (%) | 30 |
| `Invoiced %` | Decimal |  | Faturalanma oranı (%) | 31 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Code ile eşleşir |

## Job Archive

Arşivlenen proje sürümleri

> Tablo numarası 5135. SQL adı: Business Central'da `[ŞİRKET ADI$Job Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Archive]`.

**Birincil anahtar:** `No.`, `Version No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Search Description` | Code | 100 | Arama açıklaması | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 5 |
| `Creation Date` | Date |  | Oluşturma tarihi | 12 |
| `Starting Date` | Date |  | Başlangıç tarihi | 13 |
| `Ending Date` | Date |  | Bitiş tarihi | 14 |
| `Status` | Enum |  | Durum (0 Planlama, 1 Teklif, 2 Açık, 3 Tamamlandı) | 19 |
| `Person Responsible` | Code | 20 | Sorumlu kişi | 20 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 21 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 22 |
| `Job Posting Group` | Code | 20 | Proje muhasebe grubu | 23 |
| `Blocked` | Enum |  | Bloke (0 boş, 1 Kayıt, 2 Hepsi) | 24 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 29 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line Archive | 30 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 31 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 32 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 35 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 36 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Scheduled Res. Qty.` | Decimal |  | Planlanan kaynak miktarı; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 49 |
| `Resource Filter` | Code | 20 | Kaynak süzgeci; FlowFilter, SQL'de yok | 50 |
| `Posting Date Filter` | Date |  | Kayıt (muhasebeleştirme) tarihi süzgeci; FlowFilter, SQL'de yok | 51 |
| `Resource Gr. Filter` | Code | 20 | Kaynak grubu süzgeci; FlowFilter, SQL'de yok | 55 |
| `Scheduled Res. Gr. Qty.` | Decimal |  | Planlanan kaynak grubu miktarı; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 56 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 58 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 59 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 60 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 61 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 63 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 64 |
| `No. Series` | Code | 20 | Numara serisi | 66 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 67 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 68 |
| `Task Billing Method` | Enum |  | Görev faturalama yöntemi (0 Tek müşteri, 1 Birden çok müşteri) | 80 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 117 |
| `Image` | Media |  | Resim (medya) | 140 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 210 |
| `WIP Method` | Code | 20 | Devam eden iş yöntemi | 1000 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 1001 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 1002 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 1003 |
| `Planning Date Filter` | Date |  | Planlama tarihi süzgeci; FlowFilter, SQL'de yok | 1004 |
| `WIP Posting Date` | Date |  | Devam eden iş kayıt tarihi | 1008 |
| `Invoice Currency Code` | Code | 10 | Fatura para birimi kodu | 1011 |
| `Exch. Calculation (Cost)` | Option |  | Maliyette kur hesaplama (0 Yabancı para tutarı sabit, 1 Yerel para tutarı sabit) | 1012 |
| `Exch. Calculation (Price)` | Option |  | Fiyatta kur hesaplama (0 Yabancı para tutarı sabit, 1 Yerel para tutarı sabit) | 1013 |
| `Allow Schedule/Contract Lines` | Boolean |  | Bütçe ve fatura satırına izin ver | 1014 |
| `Complete` | Boolean |  | Tamamlandı | 1015 |
| `Next Invoice Date` | Date |  | Sonraki fatura tarihi; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 1024 |
| `Apply Usage Link` | Boolean |  | Kullanım bağını uygula | 1025 |
| `WIP Posting Method` | Option |  | Devam eden iş kayıt yöntemi (0 Proje bazında, 1 Proje hareketi bazında) | 1027 |
| `Calc. Recog. Sales Amount` | Decimal |  | Hesaplanan tanınan satış tutarı; FlowField, SQL'de yok, kaynağı Job Task Archive | 1030 |
| `Calc. Recog. Costs Amount` | Decimal |  | Hesaplanan tanınan maliyet tutarı; FlowField, SQL'de yok, kaynağı Job Task Archive | 1031 |
| `Calc. Recog. Sales G/L Amount` | Decimal |  | Hesaplanan ve muhasebeye tanınan satış tutarı; FlowField, SQL'de yok, kaynağı Job Task Archive | 1032 |
| `Calc. Recog. Costs G/L Amount` | Decimal |  | Hesaplanan ve muhasebeye tanınan maliyet tutarı; FlowField, SQL'de yok, kaynağı Job Task Archive | 1033 |
| `Over Budget` | Boolean |  | Bütçe aşıldı | 1035 |
| `Project Manager` | Code | 50 | Proje yöneticisi | 1036 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 2000 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 2001 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 2002 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 2003 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 2004 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 2005 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 2006 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 2007 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 2008 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 2009 |
| `Sell-to Phone No.` | Text | 30 | Sipariş müşterisi: telefon | 2010 |
| `Sell-to E-Mail` | Text | 80 | Sipariş müşterisi: e-posta | 2011 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 2012 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 3000 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 3001 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 3002 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 3003 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 3004 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 3005 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 3006 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 3007 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 3008 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 3009 |
| `No. of Archived Versions` | Integer |  | Arşivlenen sürüm sayısı; FlowField, SQL'de yok, kaynağı Job Archive | 3997 |
| `Source Doc. Exists` | Boolean |  | Kaynak belge duruyor; FlowField, SQL'de yok, kaynağı Job | 3998 |
| `Last Archived Date` | DateTime |  | Son arşivleme tarihi; FlowField, SQL'de yok, kaynağı Job Archive | 3999 |
| `External Document No.` | Code | 35 | Dış belge numarası | 4000 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 4001 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 4002 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 4003 |
| `Interaction Exist` | Boolean |  | Etkileşim kaydı var | 5043 |
| `Time Archived` | Time |  | Arşivleme saati | 5044 |
| `Date Archived` | Date |  | Arşivleme tarihi | 5045 |
| `Archived By` | Code | 50 | Arşivleyen kullanıcı | 5046 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Cost Calculation Method` | Enum |  | Maliyet hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7001 |
| `Completely Picked` | Boolean |  | Tamamı toplandı; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 7300 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Person Responsible` | [`Resource`](#resource) | No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Code ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Bill-to Country/Region Code = '' iken |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Bill-to Country/Region Code = '' iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Invoice Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Project Manager` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Archived By` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Job Task Archive

Arşivlenen proje görevleri

> Tablo numarası 5136. SQL adı: Business Central'da `[ŞİRKET ADI$Job Task Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Task Archive]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Version No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Job Task Type` | Enum |  | Görev türü (0 Kayıt, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 4 |
| `WIP-Total` | Option |  | Devam eden iş toplamı (0 boş, 1 Toplam, 2 Hariç) | 6 |
| `Job Posting Group` | Code | 20 | Proje muhasebe grubu | 7 |
| `WIP Method` | Code | 20 | Devam eden iş yöntemi | 9 |
| `Schedule (Total Cost)` | Decimal |  | Bütçe toplam maliyeti; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 10 |
| `Schedule (Total Price)` | Decimal |  | Bütçe toplam fiyatı; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 11 |
| `Usage (Total Cost)` | Decimal |  | Gerçekleşen toplam maliyet | 12 |
| `Usage (Total Price)` | Decimal |  | Gerçekleşen toplam fiyat | 13 |
| `Contract (Total Cost)` | Decimal |  | Faturalanabilir toplam maliyet; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 14 |
| `Contract (Total Price)` | Decimal |  | Faturalanabilir toplam fiyat; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 15 |
| `Contract (Invoiced Price)` | Decimal |  | Faturalanan fiyat | 16 |
| `Contract (Invoiced Cost)` | Decimal |  | Faturalanan maliyet | 17 |
| `Posting Date Filter` | Date |  | Kayıt (muhasebeleştirme) tarihi süzgeci; FlowFilter, SQL'de yok | 19 |
| `Planning Date Filter` | Date |  | Planlama tarihi süzgeci; FlowFilter, SQL'de yok | 20 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 21 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 22 |
| `No. of Blank Lines` | Integer |  | Raporda önce bırakılacak boş satır sayısı | 23 |
| `Indentation` | Integer |  | Girinti düzeyi | 24 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 30 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 31 |
| `Recognized Sales Amount` | Decimal |  | Tanınan satış tutarı | 34 |
| `Recognized Costs Amount` | Decimal |  | Tanınan maliyet tutarı | 37 |
| `Language Code` | Code | 10 | Dil kodu | 41 |
| `Recognized Sales G/L Amount` | Decimal |  | Muhasebede tanınan satış tutarı | 56 |
| `Recognized Costs G/L Amount` | Decimal |  | Muhasebede tanınan maliyet tutarı | 57 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 60 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 61 |
| `Outstanding Orders` | Decimal |  | Açık sipariş tutarı | 62 |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Alınıp faturalanmayan tutar | 63 |
| `Remaining (Total Cost)` | Decimal |  | Kalan toplam maliyet; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 64 |
| `Remaining (Total Price)` | Decimal |  | Kalan toplam fiyat; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 65 |
| `Start Date` | Date |  | Başlangıç tarihi; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 66 |
| `End Date` | Date |  | Bitiş tarihi; FlowField, SQL'de yok, kaynağı Job Planning Line Archive | 67 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 70 |
| `Bill-to Name` | Text | 100 | Fatura müşterisi: ad | 71 |
| `Bill-to Address` | Text | 100 | Fatura müşterisi: adres | 72 |
| `Bill-to Address 2` | Text | 50 | Fatura müşterisi: adresin devamı | 73 |
| `Bill-to City` | Text | 30 | Fatura müşterisi: il/ilçe | 74 |
| `Bill-to County` | Text | 30 | Fatura müşterisi: bölge/eyalet | 75 |
| `Bill-to Post Code` | Code | 20 | Fatura müşterisi: posta kodu | 76 |
| `Bill-to Country/Region Code` | Code | 10 | Fatura müşterisi: ülke/bölge kodu | 77 |
| `Bill-to Name 2` | Text | 50 | Fatura müşterisi: adın devamı | 78 |
| `Bill-to Contact No.` | Code | 20 | Fatura kesilen ilgili kişi numarası | 79 |
| `Bill-to Contact` | Text | 100 | Fatura müşterisi: ilgili kişi | 80 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 90 |
| `Sell-to Customer Name` | Text | 100 | Sipariş müşterisi: müşteri adı | 91 |
| `Sell-to Customer Name 2` | Text | 50 | Sipariş müşterisi: müşteri adının devamı | 92 |
| `Sell-to Address` | Text | 100 | Sipariş müşterisi: adres | 93 |
| `Sell-to Address 2` | Text | 50 | Sipariş müşterisi: adresin devamı | 94 |
| `Sell-to City` | Text | 30 | Sipariş müşterisi: il/ilçe | 95 |
| `Sell-to Contact` | Text | 100 | Sipariş müşterisi: ilgili kişi | 96 |
| `Sell-to Post Code` | Code | 20 | Sipariş müşterisi: posta kodu | 97 |
| `Sell-to County` | Text | 30 | Sipariş müşterisi: bölge/eyalet | 98 |
| `Sell-to Country/Region Code` | Code | 10 | Sipariş müşterisi: ülke/bölge kodu | 99 |
| `Sell-to Contact No.` | Code | 20 | Siparişi veren ilgili kişi numarası | 100 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 110 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 111 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 112 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 113 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 114 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 115 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 116 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 117 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 118 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 119 |
| `External Document No.` | Code | 35 | Dış belge numarası | 130 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 131 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 132 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 133 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 134 |
| `Invoice Currency Code` | Code | 10 | Fatura para birimi kodu | 140 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job Archive`](#job-archive) | anahtarla eşleşir |
| `Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Code ile eşleşir |
| `WIP Method` | [`Job WIP Method`](#job-wip-method) | Code ile eşleşir |
| `Totaling` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bill-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Bill-to Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Bill-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Bill-to Country/Region Code = '' iken |
| `Bill-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Bill-to Country/Region Code = '' iken |
| `Bill-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Sell-to Customer Name` | [`Customer`](02-musteri.md#customer) | Name ile eşleşir |
| `Sell-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Sell-to Country/Region Code = '' iken |
| `Sell-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Sell-to Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Sell-to Customer No. |
| `Ship-to City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Ship-to Country/Region Code = '' iken |
| `Ship-to Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Invoice Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Job Planning Line Archive

Arşivlenen proje planlama satırları

> Tablo numarası 5137. SQL adı: Business Central'da `[ŞİRKET ADI$Job Planning Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Planning Line Archive]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Version No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 1 |
| `Job No.` | Code | 20 | Proje numarası | 2 |
| `Planning Date` | Date |  | Planlama tarihi | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Type` | Enum |  | Tür (0 Kaynak, 1 Stok, 2 Ana hesap, 3 Metin) | 5 |
| `No.` | Code | 20 | Numara | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Quantity` | Decimal |  | Miktar | 9 |
| `Direct Unit Cost (LCY)` | Decimal |  | Doğrudan birim maliyet (alış fiyatı), yerel para biriminde | 11 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 12 |
| `Total Cost (LCY)` | Decimal |  | Toplam maliyet, yerel para biriminde | 13 |
| `Unit Price (LCY)` | Decimal |  | Birim satış fiyatı, yerel para biriminde | 14 |
| `Total Price (LCY)` | Decimal |  | Toplam fiyat, yerel para biriminde | 15 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 16 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 17 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 18 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 19 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 20 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 29 |
| `User ID` | Code | 50 | Kullanıcı | 30 |
| `Work Type Code` | Code | 10 | İş türü kodu | 32 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 33 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 79 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 80 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 81 |
| `Document Date` | Date |  | Belge tarihi | 83 |
| `Planning Due Date` | Date |  | Planlanan vade tarihi | 84 |
| `Qty. to Assemble` | Decimal |  | Montajı yapılacak miktar | 900 |
| `Qty. to Assemble (Base)` | Decimal |  | Montajı yapılacak miktar (temel birimde) | 901 |
| `Assemble to Order` | Boolean |  | Siparişe montaj | 902 |
| `BOM Item No.` | Code | 20 | Bağlı ürün ağacı stok numarası | 903 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 904 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1000 |
| `Line Amount (LCY)` | Decimal |  | Satır tutarı, yerel para biriminde | 1001 |
| `Unit Cost` | Decimal |  | Birim maliyet | 1002 |
| `Total Cost` | Decimal |  | Toplam maliyet | 1003 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 1004 |
| `Total Price` | Decimal |  | Toplam fiyat | 1005 |
| `Line Amount` | Decimal |  | Satır tutarı | 1006 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 1007 |
| `Line Discount Amount (LCY)` | Decimal |  | Satır iskontosu tutarı, yerel para biriminde | 1008 |
| `Cost Factor` | Decimal |  | Maliyet çarpanı | 1015 |
| `Serial No.` | Code | 50 | Seri numarası | 1019 |
| `Lot No.` | Code | 50 | Lot numarası | 1020 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 1021 |
| `Line Type` | Enum |  | Satır türü (0 Bütçe, 1 Faturalanabilir, 2 Bütçe ve faturalanabilir) | 1022 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 1023 |
| `Currency Date` | Date |  | Kur tarihi | 1024 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 1025 |
| `Schedule Line` | Boolean |  | Bütçe satırı | 1026 |
| `Contract Line` | Boolean |  | Faturalanabilir satır | 1027 |
| `Job Contract Entry No.` | Integer |  | Proje sözleşme kaydı numarası | 1030 |
| `Invoiced Amount (LCY)` | Decimal |  | Faturalanan tutar, yerel para biriminde | 1035 |
| `Invoiced Cost Amount (LCY)` | Decimal |  | Faturalanan maliyet tutarı, yerel para biriminde | 1036 |
| `VAT Unit Price` | Decimal |  | KDV'li birim fiyat | 1037 |
| `VAT Line Discount Amount` | Decimal |  | KDV'li satır iskontosu tutarı | 1038 |
| `VAT Line Amount` | Decimal |  | KDV'li satır tutarı | 1039 |
| `VAT %` | Decimal |  | KDV oranı (%) | 1041 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 1042 |
| `Job Ledger Entry No.` | Integer |  | Proje hareketi numarası | 1043 |
| `Status` | Enum |  | Durum (0 Planlama, 1 Teklif, 2 Sipariş, 3 Tamamlandı) | 1048 |
| `Ledger Entry Type` | Enum |  | Hareket kaynağı (0 boş, 1 Kaynak, 2 Stok, 3 Ana hesap) | 1050 |
| `Ledger Entry No.` | Integer |  | Hareket numarası | 1051 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 1052 |
| `Usage Link` | Boolean |  | Kullanıma bağlı | 1053 |
| `Remaining Qty.` | Decimal |  | Kalan miktar | 1060 |
| `Remaining Qty. (Base)` | Decimal |  | Kalan miktar (temel birimde) | 1061 |
| `Remaining Total Cost` | Decimal |  | Kalan toplam maliyet | 1062 |
| `Remaining Total Cost (LCY)` | Decimal |  | Kalan toplam maliyet, yerel para biriminde | 1063 |
| `Remaining Line Amount` | Decimal |  | Kalan satır tutarı | 1064 |
| `Remaining Line Amount (LCY)` | Decimal |  | Kalan satır tutarı, yerel para biriminde | 1065 |
| `Qty. Posted` | Decimal |  | Kaydedilen miktar | 1070 |
| `Qty. to Transfer to Journal` | Decimal |  | Günlüğe aktarılacak miktar | 1071 |
| `Posted Total Cost` | Decimal |  | Kaydedilen toplam maliyet | 1072 |
| `Posted Total Cost (LCY)` | Decimal |  | Kaydedilen toplam maliyet, yerel para biriminde | 1073 |
| `Posted Line Amount` | Decimal |  | Kaydedilen satır tutarı | 1074 |
| `Posted Line Amount (LCY)` | Decimal |  | Kaydedilen satır tutarı, yerel para biriminde | 1075 |
| `Qty. Transferred to Invoice` | Decimal |  | Faturaya aktarılan miktar | 1080 |
| `Qty. to Transfer to Invoice` | Decimal |  | Faturaya aktarılacak miktar | 1081 |
| `Qty. Invoiced` | Decimal |  | Faturalanan miktar | 1090 |
| `Qty. to Invoice` | Decimal |  | Faturalanacak miktar | 1091 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar | 1100 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde) | 1101 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 1102 |
| `Planned` | Boolean |  | Planlandı | 1103 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5403 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 5410 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 5790 |
| `Promised Delivery Date` | Date |  | Söz verilen teslim tarihi | 5791 |
| `Planned Delivery Date` | Date |  | Planlanan teslim tarihi | 5794 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Cost Calculation Method` | Enum |  | Maliyet hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7001 |
| `Pick Qty.` | Decimal |  | Toplama miktarı | 7300 |
| `Qty. Picked` | Decimal |  | Toplanan miktar | 7301 |
| `Qty. Picked (Base)` | Decimal |  | Toplanan miktar (temel birimde) | 7302 |
| `Completely Picked` | Boolean |  | Tamamı toplandı | 7303 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde) | 7304 |
| `Qty. on Journal` | Decimal |  | Günlükteki miktar | 7305 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 5900 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job Archive`](#job-archive) | anahtarla eşleşir |
| `No.` | [`Resource`](#resource) | No. ile eşleşir; Type = Resource iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Type = Item iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = Text iken |
| `Resource Group No.` | [`Resource Group`](#resource-group) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Code ile eşleşir; Resource No. = No.; Type = Resource iken |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `BOM Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Job Task No.` | [`Job Task Archive`](#job-task-archive) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](#job-ledger-entry) | Entry No. ile eşleşir |
| `Ledger Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Entry No. ile eşleşir; Ledger Entry Type = Resource iken |
| `Ledger Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir; Ledger Entry Type = Item iken |
| `Ledger Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir; Ledger Entry Type = G/L Account iken |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = No.; Type = Item iken |
| `Bin Code` | [`Bin`](09-depo.md#bin) | Code ile eşleşir; Location Code = Location Code |

## Jobs Setup

Proje kurulumu (tek satır)

> Tablo numarası 315. SQL adı: Business Central'da `[ŞİRKET ADI$Jobs Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Jobs Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Job Nos.` | Code | 20 | Proje numara serisi | 2 |
| `Apply Usage Link by Default` | Boolean |  | Kullanım bağı varsayılan olsun | 3 |
| `Default WIP Method` | Code | 20 | Varsayılan devam eden iş yöntemi | 4 |
| `Default Job Posting Group` | Code | 20 | Varsayılan proje muhasebe grubu | 5 |
| `Default WIP Posting Method` | Option |  | Varsayılan devam eden iş kayıt yöntemi (0 Proje bazında, 1 Proje hareketi bazında) | 6 |
| `Allow Sched/Contract Lines Def` | Boolean |  | Bütçe ve fatura satırına varsayılan izin | 7 |
| `Document No. Is Job No.` | Boolean |  | Belge numarası proje numarasıdır | 9 |
| `Default Task Billing Method` | Enum |  | Varsayılan görev faturalama yöntemi (0 Tek müşteri, 1 Birden çok müşteri) | 10 |
| `Logo Position on Documents` | Option |  | Belgelerde logo yeri (0 Logo yok, 1 Sol, 2 Orta, 3 Sağ) | 31 |
| `Job WIP Nos.` | Code | 20 | Devam eden iş numara serisi | 40 |
| `Archive Jobs` | Enum |  | Projeleri arşivle (0 Hiçbir zaman, 1 Soru, 2 Her zaman) | 50 |
| `Automatic Update Job Item Cost` | Boolean |  | Proje stok maliyetini kendiliğinden güncelle | 1001 |
| `Price List Nos.` | Code | 20 | Fiyat listesi numara serisi | 7000 |
| `Default Sales Price List Code` | Code | 20 | Varsayılan satış fiyat listesi | 7003 |
| `Default Purch Price List Code` | Code | 20 | Varsayılan alış fiyat listesi | 7004 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Default WIP Method` | [`Job WIP Method`](#job-wip-method) | Code ile eşleşir |
| `Default Job Posting Group` | [`Job Posting Group`](#job-posting-group) | Code ile eşleşir |
| `Job WIP Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Price List Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Default Sales Price List Code` | [`Price List Header`](07-fiyat.md#price-list-header) | Code ile eşleşir |
| `Default Purch Price List Code` | [`Price List Header`](07-fiyat.md#price-list-header) | Code ile eşleşir |

## Resource

Kaynak kartı (kişi veya makine)

> Tablo numarası 156. SQL adı: Business Central'da `[ŞİRKET ADI$Resource$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Kaynak numarası | 1 |
| `Type` | Enum |  | Tür (0 Kişi, 1 Makine) | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Search Name` | Code | 100 | Arama adı | 4 |
| `Name 2` | Text | 50 | Adın devamı | 5 |
| `Address` | Text | 100 | Adres | 6 |
| `Address 2` | Text | 50 | Adresin devamı | 7 |
| `City` | Text | 30 | İl/ilçe | 8 |
| `Social Security No.` | Text | 30 | Sosyal güvenlik numarası | 9 |
| `Job Title` | Text | 30 | Görev unvanı | 10 |
| `Education` | Text | 30 | Eğitim | 11 |
| `Contract Class` | Text | 30 | Sözleşme sınıfı | 12 |
| `Employment Date` | Date |  | İşe giriş tarihi | 13 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 14 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 16 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 17 |
| `Base Unit of Measure` | Code | 10 | Temel ölçü birimi | 18 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 19 |
| `Indirect Cost %` | Decimal |  | Dolaylı maliyet (%) | 20 |
| `Unit Cost` | Decimal |  | Birim maliyet | 21 |
| `Profit %` | Decimal |  | Kâr oranı (%) | 22 |
| `Price/Profit Calculation` | Option |  | Fiyat/kâr hesaplama ilişkisi (0 Kâr = fiyat - maliyet, 1 Fiyat = maliyet + kâr, 2 İlişki yok) | 23 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 24 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 25 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 26 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 27 |
| `Blocked` | Boolean |  | Bloke | 38 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 39 |
| `Unit of Measure Filter` | Code | 10 | Ölçü birimi süzgeci; FlowFilter, SQL'de yok | 40 |
| `Capacity` | Decimal |  | Kapasite; FlowField, SQL'de yok, kaynağı Res. Capacity Entry | 41 |
| `Qty. on Order (Job)` | Decimal |  | Projelerde siparişteki miktar; FlowField, SQL'de yok, kaynağı Job Planning Line | 42 |
| `Qty. Quoted (Job)` | Decimal |  | Projelerde teklif edilen miktar; FlowField, SQL'de yok, kaynağı Job Planning Line | 43 |
| `Usage (Qty.)` | Decimal |  | Kullanılan miktar; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 44 |
| `Usage (Cost)` | Decimal |  | Kullanım maliyeti; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 45 |
| `Usage (Price)` | Decimal |  | Kullanım fiyatı; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 46 |
| `Sales (Qty.)` | Decimal |  | Satış miktarı; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 47 |
| `Sales (Cost)` | Decimal |  | Satışın maliyeti; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 48 |
| `Sales (Price)` | Decimal |  | Satış fiyatı; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 49 |
| `Chargeable Filter` | Boolean |  | Ücretlendirilir süzgeci; FlowFilter, SQL'de yok | 50 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 51 |
| `Post Code` | Code | 20 | Posta kodu | 53 |
| `County` | Text | 30 | Bölge/eyalet | 54 |
| `Automatic Ext. Texts` | Boolean |  | Ek metinler kendiliğinden eklensin mi | 55 |
| `No. Series` | Code | 20 | Numara serisi | 56 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 57 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 58 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 59 |
| `IC Partner Purch. G/L Acc. No.` | Code | 20 | Şirketler arası ortağın alış hesabı | 60 |
| `Unit Group Exists` | Boolean |  | Birim grubu var; FlowField, SQL'de yok, kaynağı Unit Group | 61 |
| `Image` | Media |  | Resim (medya) | 140 |
| `Privacy Blocked` | Boolean |  | Gizlilik nedeniyle bloke | 150 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Qty. on Assembly Order` | Decimal |  | Montaj emirlerindeki miktar; FlowField, SQL'de yok, kaynağı Assembly Line | 900 |
| `Use Time Sheet` | Boolean |  | Zaman çizelgesi kullan | 950 |
| `Time Sheet Owner User ID` | Code | 50 | Zaman çizelgesinin sahibi | 951 |
| `Time Sheet Approver User ID` | Code | 50 | Zaman çizelgesini onaylayan | 952 |
| `Default Deferral Template Code` | Code | 10 | Varsayılan erteleme şablonu kodu | 1700 |
| `Qty. on Service Order` | Decimal |  | Servis siparişlerindeki miktar; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5900 |
| `Service Zone Filter` | Code | 10 | Servis bölgesi süzgeci | 5901 |
| `In Customer Zone` | Boolean |  | Müşterinin servis bölgesinde; FlowField, SQL'de yok, kaynağı Resource Service Zone | 5902 |
| `Default Sust. Account` | Code | 20 | Varsayılan sürdürülebilirlik hesabı; Sustainability eklentisi | 6210 |
| `Default CO2 Emission` | Decimal |  | Varsayılan CO2 emisyonu; Sustainability eklentisi | 6211 |
| `Default CH4 Emission` | Decimal |  | Varsayılan CH4 emisyonu; Sustainability eklentisi | 6212 |
| `Default N2O Emission` | Decimal |  | Varsayılan N2O emisyonu; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6214 |
| `CO2e Last Date Modified` | Date |  | CO2 eşdeğerinin son değiştiği tarih; Sustainability eklentisi | 6215 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Exclude From Service Decl.` | Boolean |  | Hizmet beyanı dışında tut; Service Declaration eklentisi | 5011 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Resource Group No.` | [`Resource Group`](#resource-group) | No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Base Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Partner Purch. G/L Acc. No.` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | No. ile eşleşir |
| `Time Sheet Owner User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Time Sheet Approver User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Default Deferral Template Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Service Zone Filter` | [`Service Zone`](15-servis.md#service-zone) | Code ile eşleşir |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Resource Group

Kaynak grupları

> Tablo numarası 152. SQL adı: Business Central'da `[ŞİRKET ADI$Resource Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource Group]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 22 |
| `Capacity` | Decimal |  | Kapasite; FlowField, SQL'de yok, kaynağı Res. Capacity Entry | 23 |
| `Qty. on Order (Job)` | Decimal |  | Projelerde siparişteki miktar; FlowField, SQL'de yok, kaynağı Job Planning Line | 24 |
| `Qty. Quoted (Job)` | Decimal |  | Projelerde teklif edilen miktar; FlowField, SQL'de yok, kaynağı Job Planning Line | 25 |
| `Unit of Measure Filter` | Code | 10 | Ölçü birimi süzgeci; FlowFilter, SQL'de yok | 26 |
| `Usage (Qty.)` | Decimal |  | Kullanılan miktar; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 27 |
| `Usage (Cost)` | Decimal |  | Kullanım maliyeti; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 28 |
| `Usage (Price)` | Decimal |  | Kullanım fiyatı; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 29 |
| `Sales (Qty.)` | Decimal |  | Satış miktarı; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 30 |
| `Sales (Cost)` | Decimal |  | Satışın maliyeti; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 31 |
| `Sales (Price)` | Decimal |  | Satış fiyatı; FlowField, SQL'de yok, kaynağı Res. Ledger Entry | 32 |
| `Chargeable Filter` | Boolean |  | Ücretlendirilir süzgeci; FlowFilter, SQL'de yok | 33 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 34 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 35 |
| `No. of Resources Assigned` | Integer |  | Gruptaki kaynak sayısı; FlowField, SQL'de yok, kaynağı Resource | 36 |
| `Qty. on Service Order` | Decimal |  | Servis siparişlerindeki miktar; FlowField, SQL'de yok, kaynağı Service Order Allocation | 5900 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |

## Res. Ledger Entry

Kaynak hareketleri

> Tablo numarası 203. SQL adı: Business Central'da `[ŞİRKET ADI$Res_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Res_ Ledger Entry]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Entry Type` | Enum |  | Hareket türü (0 Kullanım, 1 Satış, 2 Alış) | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Resource No.` | Code | 20 | Kaynak numarası | 5 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Work Type Code` | Code | 10 | İş türü kodu | 8 |
| `Job No.` | Code | 20 | Proje numarası | 9 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 10 |
| `Quantity` | Decimal |  | Miktar | 11 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 12 |
| `Unit Cost` | Decimal |  | Birim maliyet | 13 |
| `Total Cost` | Decimal |  | Toplam maliyet | 14 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 15 |
| `Total Price` | Decimal |  | Toplam fiyat | 16 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 17 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 18 |
| `User ID` | Code | 50 | Kullanıcı | 20 |
| `Source Code` | Code | 10 | Kaynak kodu | 21 |
| `Chargeable` | Boolean |  | Ücretlendirilir | 22 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 23 |
| `Reason Code` | Code | 10 | Neden kodu | 24 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 25 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 26 |
| `Document Date` | Date |  | Belge tarihi | 27 |
| `External Document No.` | Code | 35 | Dış belge numarası | 28 |
| `No. Series` | Code | 20 | Numara serisi | 29 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı) | 30 |
| `Source No.` | Code | 20 | Kaynak numarası | 31 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 32 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 33 |
| `Resource Register No.` | Integer |  | Kaynak kayıt defteri numarası | 34 |
| `Order Type` | Enum |  | Emir türü (0 boş, 1 Üretim, 2 Transfer, 3 Servis, 4 Montaj) | 90 |
| `Order No.` | Code | 20 | Sipariş numarası | 91 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 92 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |
| `Resource Group No.` | [`Resource Group`](#resource-group) | No. ile eşleşir |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Resource Register No.` | [`Resource Register`](#resource-register) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Res. Journal Line

Kaydedilmemiş kaynak günlüğü satırları

> Tablo numarası 207. SQL adı: Business Central'da `[ŞİRKET ADI$Res_ Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Res_ Journal Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Service Declaration `$e2ae191d-8829-44c3-a373-3749a2742d4d`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Entry Type` | Enum |  | Hareket türü (0 Kullanım, 1 Satış, 2 Alış) | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Resource No.` | Code | 20 | Kaynak numarası | 6 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Work Type Code` | Code | 10 | İş türü kodu | 9 |
| `Job No.` | Code | 20 | Proje numarası | 10 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 11 |
| `Quantity` | Decimal |  | Miktar | 12 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 13 |
| `Unit Cost` | Decimal |  | Birim maliyet | 14 |
| `Total Cost` | Decimal |  | Toplam maliyet | 15 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 16 |
| `Total Price` | Decimal |  | Toplam fiyat | 17 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 18 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 19 |
| `Source Code` | Code | 10 | Kaynak kodu | 21 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 23 |
| `Reason Code` | Code | 10 | Neden kodu | 24 |
| `Recurring Method` | Option |  | Yineleme yöntemi (0 boş, 1 Sabit, 2 Değişken) | 25 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 26 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 27 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 28 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 29 |
| `Document Date` | Date |  | Belge tarihi | 30 |
| `External Document No.` | Code | 35 | Dış belge numarası | 31 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 32 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı) | 33 |
| `Source No.` | Code | 20 | Kaynak numarası | 34 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 35 |
| `Order Type` | Enum |  | Emir türü (0 boş, 1 Üretim, 2 Transfer, 3 Servis, 4 Montaj) | 90 |
| `Order No.` | Code | 20 | Sipariş numarası | 91 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 92 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 950 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 951 |
| `Time Sheet Date` | Date |  | Zaman çizelgesi tarihi | 952 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 959 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6217 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6218 |
| `Service Transaction Type Code` | Code | 20 | Hizmet işlem türü kodu; Service Declaration eklentisi | 5010 |
| `Applicable For Serv. Decl.` | Boolean |  | Hizmet beyanına girer; Service Declaration eklentisi | 5011 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Res. Journal Template`](#res-journal-template) | Name ile eşleşir |
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |
| `Resource Group No.` | [`Resource Group`](#resource-group) | No. ile eşleşir |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Unit of Measure Code` | [`Resource Unit of Measure`](#resource-unit-of-measure) | Code ile eşleşir; Resource No. = Resource No. |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Journal Batch Name` | [`Res. Journal Batch`](#res-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | No. ile eşleşir |
| `Time Sheet Line No.` | [`Time Sheet Line`](#time-sheet-line) | Line No. ile eşleşir; Time Sheet No. = Time Sheet No. |
| `Time Sheet Date` | [`Time Sheet Detail`](#time-sheet-detail) | Date ile eşleşir; Time Sheet No. = Time Sheet No.; Time Sheet Line No. = Time Sheet Line No. |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Service Transaction Type Code` | [`Service Transaction Type`](29-diger-eklentiler.md#service-transaction-type) | Code ile eşleşir |

## Res. Capacity Entry

Kaynakların kapasite kayıtları

> Tablo numarası 160. SQL adı: Business Central'da `[ŞİRKET ADI$Res_ Capacity Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Res_ Capacity Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Resource No.` | Code | 20 | Kaynak numarası | 2 |
| `Resource Group No.` | Code | 20 | Kaynak grubu numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Capacity` | Decimal |  | Kapasite | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |
| `Resource Group No.` | [`Resource Group`](#resource-group) | No. ile eşleşir |

## Resource Register

Kaynak kayıt defteri

> Tablo numarası 240. SQL adı: Business Central'da `[ŞİRKET ADI$Resource Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource Register]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `From Entry No.` | Integer |  | İlk kayıt numarası | 2 |
| `To Entry No.` | Integer |  | Son kayıt numarası | 3 |
| `Creation Date` | Date |  | Oluşturma tarihi | 4 |
| `Source Code` | Code | 10 | Kaynak kodu | 5 |
| `User ID` | Code | 50 | Kullanıcı | 6 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 7 |
| `Creation Time` | Time |  | Oluşturma saati | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `From Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Entry No. ile eşleşir |
| `To Entry No.` | [`Res. Ledger Entry`](#res-ledger-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Resource Unit of Measure

Kaynağın ölçü birimleri

> Tablo numarası 205. SQL adı: Business Central'da `[ŞİRKET ADI$Resource Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource Unit of Measure]`.

**Birincil anahtar:** `Resource No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Resource No.` | Code | 20 | Kaynak numarası | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 3 |
| `Related to Base Unit of Meas.` | Boolean |  | Temel ölçü birimiyle ilişkili | 4 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |
| `Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Resources Setup

Kaynak kurulumu (tek satır)

> Tablo numarası 314. SQL adı: Business Central'da `[ŞİRKET ADI$Resources Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resources Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Resource Nos.` | Code | 20 | Kaynak numara serisi | 2 |
| `Time Sheet Nos.` | Code | 20 | Zaman çizelgesi numara serisi | 950 |
| `Time Sheet First Weekday` | Option |  | Zaman çizelgesinin ilk günü (0 Pazartesi, 1 Salı, 2 Çarşamba, 3 Perşembe, 4 Cuma, 5 Cumartesi, 6 Pazar) | 951 |
| `Time Sheet by Job Approval` | Option |  | Proje çizelgelerini kim onaylar (0 Hiçbir zaman, 1 Yalnızca makine, 2 Her zaman) | 952 |
| `Time Sheet Submission Policy` | Option |  | Boş çizelge gönderme kuralı (0 Boş satırlar gönderilmez, 1 Boş satırda hata ver) | 954 |
| `Incl. Time Sheet Date in Jnl.` | Boolean |  | Günlük açıklamasına çizelge tarihini ekle | 955 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Resource Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Time Sheet Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Work Type

İş türleri (mesai, fazla mesai vb.)

> Tablo numarası 200. SQL adı: Business Central'da `[ŞİRKET ADI$Work Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Work Type]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Time Sheet Header

Zaman çizelgesi başlıkları

> Tablo numarası 950. SQL adı: Business Central'da `[ŞİRKET ADI$Time Sheet Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Time Sheet Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Starting Date` | Date |  | Başlangıç tarihi | 3 |
| `Ending Date` | Date |  | Bitiş tarihi | 4 |
| `Resource No.` | Code | 20 | Kaynak numarası | 5 |
| `Resource Name` | Text | 100 | Kaynak adı; FlowField, SQL'de yok, kaynağı Resource | 6 |
| `Owner User ID` | Code | 50 | Sahibi olan kullanıcı | 7 |
| `Approver User ID` | Code | 50 | Onaylayacak kullanıcı | 8 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Unit of Measure` | Code | 10 | Ölçü birimi; FlowField, SQL'de yok, kaynağı Resource | 11 |
| `Open Exists` | Boolean |  | Açık satır var; FlowField, SQL'de yok, kaynağı Time Sheet Line | 12 |
| `Submitted Exists` | Boolean |  | Gönderilmiş satır var; FlowField, SQL'de yok, kaynağı Time Sheet Line | 13 |
| `Rejected Exists` | Boolean |  | Reddedilmiş satır var; FlowField, SQL'de yok, kaynağı Time Sheet Line | 14 |
| `Approved Exists` | Boolean |  | Onaylanmış satır var; FlowField, SQL'de yok, kaynağı Time Sheet Line | 15 |
| `Posted Exists` | Boolean |  | Kaydedilmiş satır var; FlowField, SQL'de yok, kaynağı Time Sheet Posting Entry | 16 |
| `Lines Exist` | Boolean |  | Satır var; FlowField, SQL'de yok, kaynağı Time Sheet Line | 18 |
| `Quantity` | Decimal |  | Miktar; FlowField, SQL'de yok, kaynağı Time Sheet Detail | 20 |
| `Posted Quantity` | Decimal |  | Kaydedilen miktar; FlowField, SQL'de yok, kaynağı Time Sheet Posting Entry | 21 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Time Sheet Comment Line | 26 |
| `Status Filter` | Enum |  | Durum süzgeci (0 Açık, 1 Gönderildi, 2 Reddedildi, 3 Onaylandı); FlowFilter, SQL'de yok | 30 |
| `Job No. Filter` | Code | 20 | Proje numarası süzgeci; FlowFilter, SQL'de yok | 31 |
| `Job Task No. Filter` | Code | 20 | Proje görevi numarası süzgeci; FlowFilter, SQL'de yok | 32 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 33 |
| `Posted Filter` | Boolean |  | Kaydedildi süzgeci; FlowFilter, SQL'de yok | 34 |
| `Type Filter` | Enum |  | Tür süzgeci (0 boş, 1 Kaynak, 2 Proje, 3 Servis, 4 Devamsızlık, 5 Montaj emri); FlowFilter, SQL'de yok | 35 |
| `Quantity Open` | Decimal |  | Açık miktar; FlowField, SQL'de yok, kaynağı Time Sheet Detail | 40 |
| `Quantity Submitted` | Decimal |  | Gönderilen miktar; FlowField, SQL'de yok, kaynağı Time Sheet Detail | 41 |
| `Quantity Approved` | Decimal |  | Onaylanan miktar; FlowField, SQL'de yok, kaynağı Time Sheet Detail | 42 |
| `Quantity Rejected` | Decimal |  | Reddedilen miktar; FlowField, SQL'de yok, kaynağı Time Sheet Detail | 43 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |
| `Owner User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Approver User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Time Sheet Line

Zaman çizelgesi satırları

> Tablo numarası 951. SQL adı: Business Central'da `[ŞİRKET ADI$Time Sheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Time Sheet Line]`.

**Birincil anahtar:** `Time Sheet No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Time Sheet Starting Date` | Date |  | Zaman çizelgesi başlangıç tarihi | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Kaynak, 2 Proje, 3 Servis, 4 Devamsızlık, 5 Montaj emri) | 5 |
| `Job No.` | Code | 20 | Proje numarası | 6 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 7 |
| `Cause of Absence Code` | Code | 10 | Devamsızlık nedeni kodu | 9 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Work Type Code` | Code | 10 | İş türü kodu | 11 |
| `Approver ID` | Code | 50 | Onaylayacak kullanıcı | 12 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 13 |
| `Service Order Line No.` | Integer |  | Servis siparişi satır numarası | 14 |
| `Total Quantity` | Decimal |  | Toplam miktar; FlowField, SQL'de yok, kaynağı Time Sheet Detail | 15 |
| `Chargeable` | Boolean |  | Ücretlendirilir | 17 |
| `Assembly Order No.` | Code | 20 | Montaj emri numarası | 18 |
| `Assembly Order Line No.` | Integer |  | Montaj emri satır numarası | 19 |
| `Status` | Enum |  | Durum (0 Açık, 1 Gönderildi, 2 Reddedildi, 3 Onaylandı) | 20 |
| `Approved By` | Code | 50 | Onaylayan kullanıcı | 21 |
| `Approval Date` | Date |  | Onay tarihi | 22 |
| `Posted` | Boolean |  | Kaydedildi | 23 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Time Sheet Comment Line | 26 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Id` | Guid |  | Proje kaydının SystemId değeri | 8002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | No. ile eşleşir |
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Cause of Absence Code` | [`Cause of Absence`](14-insan-kaynaklari.md#cause-of-absence) | Code ile eşleşir |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Approver ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Service Order No.` | [`Service Header`](15-servis.md#service-header) | No. ile eşleşir; Posted = false iken |
| `Assembly Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; Posted = false iken |
| `Approved By` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Job Id` | [`Job`](#job) | SystemId ile eşleşir |

## Time Sheet Detail

Zaman çizelgesinin günlük saatleri

> Tablo numarası 952. SQL adı: Business Central'da `[ŞİRKET ADI$Time Sheet Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Time Sheet Detail]`.

**Birincil anahtar:** `Time Sheet No.`, `Time Sheet Line No.`, `Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 1 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 2 |
| `Date` | Date |  | Tarih | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Kaynak, 2 Proje, 3 Servis, 4 Devamsızlık, 5 Montaj emri) | 4 |
| `Resource No.` | Code | 20 | Kaynak numarası | 5 |
| `Job No.` | Code | 20 | Proje numarası | 6 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 7 |
| `Cause of Absence Code` | Code | 10 | Devamsızlık nedeni kodu | 9 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Posted Quantity` | Decimal |  | Kaydedilen miktar | 16 |
| `Assembly Order No.` | Code | 20 | Montaj emri numarası | 18 |
| `Assembly Order Line No.` | Integer |  | Montaj emri satır numarası | 19 |
| `Status` | Enum |  | Durum (0 Açık, 1 Gönderildi, 2 Reddedildi, 3 Onaylandı) | 20 |
| `Posted` | Boolean |  | Kaydedildi | 23 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Last Modified DateTime` | DateTime |  | Son değişiklik tarihi ve saati | 8001 |
| `Job Id` | Guid |  | Proje kaydının SystemId değeri | 8002 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 13 |
| `Service Order Line No.` | Integer |  | Servis siparişi satır numarası | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | No. ile eşleşir |
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Cause of Absence Code` | [`Cause of Absence`](14-insan-kaynaklari.md#cause-of-absence) | Code ile eşleşir |
| `Assembly Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; Posted = false iken |
| `Job Id` | [`Job`](#job) | SystemId ile eşleşir |
| `Service Order No.` | [`Service Header`](15-servis.md#service-header) | No. ile eşleşir; Posted = false iken |

## Time Sheet Posting Entry

Zaman çizelgesinden kaydedilen saatler

> Tablo numarası 958. SQL adı: Business Central'da `[ŞİRKET ADI$Time Sheet Posting Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Time Sheet Posting Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 2 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 3 |
| `Time Sheet Date` | Date |  | Zaman çizelgesi tarihi | 4 |
| `Quantity` | Decimal |  | Miktar | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Description` | Text | 100 | Açıklama | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header`](#time-sheet-header) | No. ile eşleşir |

## Time Sheet Header Archive

Arşivlenen zaman çizelgesi başlıkları

> Tablo numarası 954. SQL adı: Business Central'da `[ŞİRKET ADI$Time Sheet Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Time Sheet Header Archive]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Starting Date` | Date |  | Başlangıç tarihi | 3 |
| `Ending Date` | Date |  | Bitiş tarihi | 4 |
| `Resource No.` | Code | 20 | Kaynak numarası | 5 |
| `Owner User ID` | Code | 50 | Sahibi olan kullanıcı | 7 |
| `Approver User ID` | Code | 50 | Onaylayacak kullanıcı | 8 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Unit of Measure` | Code | 10 | Ölçü birimi; FlowField, SQL'de yok, kaynağı Resource | 11 |
| `Quantity` | Decimal |  | Miktar; FlowField, SQL'de yok, kaynağı Time Sheet Detail Archive | 20 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Time Sheet Comment Line | 26 |
| `Status Filter` | Enum |  | Durum süzgeci (0 Açık, 1 Gönderildi, 2 Reddedildi, 3 Onaylandı); FlowFilter, SQL'de yok | 30 |
| `Job No. Filter` | Code | 20 | Proje numarası süzgeci; FlowFilter, SQL'de yok | 31 |
| `Job Task No. Filter` | Code | 20 | Proje görevi numarası süzgeci; FlowFilter, SQL'de yok | 32 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 33 |
| `Posted Filter` | Boolean |  | Kaydedildi süzgeci; FlowFilter, SQL'de yok | 34 |
| `Type Filter` | Enum |  | Tür süzgeci (0 boş, 1 Kaynak, 2 Proje, 3 Servis, 4 Devamsızlık, 5 Montaj emri); FlowFilter, SQL'de yok | 35 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |
| `Owner User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Approver User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Time Sheet Line Archive

Arşivlenen zaman çizelgesi satırları

> Tablo numarası 955. SQL adı: Business Central'da `[ŞİRKET ADI$Time Sheet Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Time Sheet Line Archive]`.

**Birincil anahtar:** `Time Sheet No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Time Sheet Starting Date` | Date |  | Zaman çizelgesi başlangıç tarihi | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Kaynak, 2 Proje, 3 Servis, 4 Devamsızlık, 5 Montaj emri) | 5 |
| `Job No.` | Code | 20 | Proje numarası | 6 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 7 |
| `Cause of Absence Code` | Code | 10 | Devamsızlık nedeni kodu | 9 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Work Type Code` | Code | 10 | İş türü kodu | 11 |
| `Approver ID` | Code | 50 | Onaylayacak kullanıcı | 12 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 13 |
| `Total Quantity` | Decimal |  | Toplam miktar; FlowField, SQL'de yok, kaynağı Time Sheet Detail Archive | 15 |
| `Chargeable` | Boolean |  | Ücretlendirilir | 17 |
| `Assembly Order No.` | Code | 20 | Montaj emri numarası | 18 |
| `Assembly Order Line No.` | Integer |  | Montaj emri satır numarası | 19 |
| `Status` | Enum |  | Durum (0 Açık, 1 Gönderildi, 2 Reddedildi, 3 Onaylandı) | 20 |
| `Approved By` | Code | 50 | Onaylayan kullanıcı | 21 |
| `Approval Date` | Date |  | Onay tarihi | 22 |
| `Posted` | Boolean |  | Kaydedildi | 23 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Time Sheet Comment Line | 26 |
| `Service Order Line No.` | Integer |  | Servis siparişi satır numarası | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header Archive`](#time-sheet-header-archive) | No. ile eşleşir |
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Cause of Absence Code` | [`Cause of Absence`](14-insan-kaynaklari.md#cause-of-absence) | Code ile eşleşir |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Approver ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `Service Order No.` | [`Service Header`](15-servis.md#service-header) | No. ile eşleşir; Posted = false iken |
| `Assembly Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; Posted = false iken |
| `Approved By` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Job Assigned Resource

Projeye atanan kaynaklar

> Tablo numarası 1008. SQL adı: Business Central'da `[ŞİRKET ADI$Job Assigned Resource$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Assigned Resource]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Resource No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Resource No.` | Code | 20 | Kaynak numarası | 3 |
| `Resource Name` | Text | 100 | Kaynak adı; FlowField, SQL'de yok, kaynağı Resource | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |

## Job Assigned Resource Archive

Arşivlenen projeye atanan kaynaklar

> Tablo numarası 5140. SQL adı: Business Central'da `[ŞİRKET ADI$Job Assigned Resource Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Assigned Resource Archive]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Resource No.`, `Version No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Resource No.` | Code | 20 | Kaynak numarası | 3 |
| `Resource Name` | Text | 100 | Kaynak adı; FlowField, SQL'de yok, kaynağı Resource | 4 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job Archive`](#job-archive) | anahtarla eşleşir |
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |

## Job WIP Warning

Devam eden iş hesabının uyarıları

> Tablo numarası 1007. SQL adı: Business Central'da `[ŞİRKET ADI$Job WIP Warning$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job WIP Warning]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Job No.` | Code | 20 | Proje numarası | 2 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 3 |
| `Job WIP Total Entry No.` | Integer |  | Devam eden iş toplamının kayıt numarası | 4 |
| `Warning Message` | Text | 250 | Uyarı metni | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir |
| `Job WIP Total Entry No.` | [`Job WIP Total`](#job-wip-total) | Entry No. ile eşleşir |

## Job Entry No.

Proje hareketlerinin son numarası

> Tablo numarası 1015. SQL adı: Business Central'da `[ŞİRKET ADI$Job Entry No_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Entry No_]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |

## Job Journal Quantity

Proje günlüğü mutabakatında ölçü birimine göre miktarlar

> Tablo numarası 278. SQL adı: Business Central'da `[ŞİRKET ADI$Job Journal Quantity$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Journal Quantity]`.

**Birincil anahtar:** `Is Total`, `Unit of Measure Code`, `Line Type`, `Work Type Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Is Total` | Boolean |  | Toplam satırı mı | 1 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 2 |
| `Line Type` | Option |  | Satır türü (0 boş, 1 Toplam) | 3 |
| `Work Type Code` | Code | 10 | İş türü kodu | 4 |
| `Quantity` | Decimal |  | Miktar | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |

## Job Planning Line - Calendar

Planlama satırı için gönderilen takvim davetleri

> Tablo numarası 1034. SQL adı: Business Central'da `[ŞİRKET ADI$Job Planning Line - Calendar$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Planning Line - Calendar]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Planning Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Planning Line No.` | Integer |  | Planlama satırı numarası | 3 |
| `Resource No.` | Code | 20 | Kaynak numarası | 4 |
| `Planning Date` | Date |  | Planlama tarihi | 6 |
| `Quantity` | Decimal |  | Miktar | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `UID` | Guid |  | Takvim daveti kimliği | 9 |
| `Sequence` | Integer |  | Sıra | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job Planning Line`](#job-planning-line) | Job No. ile eşleşir |
| `Job Task No.` | [`Job Planning Line`](#job-planning-line) | Job Task No. ile eşleşir |
| `Planning Line No.` | [`Job Planning Line`](#job-planning-line) | Line No. ile eşleşir |
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |

## Job Resource Price

Eski fiyat yapısında projeye özel kaynak fiyatları

> Tablo numarası 1012. SQL adı: Business Central'da `[ŞİRKET ADI$Job Resource Price$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Resource Price]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Type`, `Code`, `Work Type Code`, `Currency Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Type` | Option |  | Tür (0 Kaynak, 1 Kaynak grubu, 2 Hepsi) | 3 |
| `Code` | Code | 20 | Kod | 4 |
| `Work Type Code` | Code | 10 | İş türü kodu | 5 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 6 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 7 |
| `Unit Cost Factor` | Decimal |  | Birim maliyet çarpanı | 8 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 9 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Apply Job Price` | Boolean |  | Proje fiyatını uygula | 11 |
| `Apply Job Discount` | Boolean |  | Proje iskontosunu uygula | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Code` | [`Resource`](#resource) | No. ile eşleşir; Type = Resource iken |
| `Code` | [`Resource Group`](#resource-group) | No. ile eşleşir; Type = Group(Resource) iken |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Job Item Price

Eski fiyat yapısında projeye özel stok fiyatları

> Tablo numarası 1013. SQL adı: Business Central'da `[ŞİRKET ADI$Job Item Price$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Item Price]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `Item No.`, `Variant Code`, `Unit of Measure Code`, `Currency Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `Item No.` | Code | 20 | Stok numarası | 3 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 4 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 5 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 6 |
| `Unit Cost Factor` | Decimal |  | Birim maliyet çarpanı | 7 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 8 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı Item | 9 |
| `Variant Code` | Code | 10 | Varyant kodu | 10 |
| `Apply Job Price` | Boolean |  | Proje fiyatını uygula | 11 |
| `Apply Job Discount` | Boolean |  | Proje iskontosunu uygula | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Job G/L Account Price

Eski fiyat yapısında projeye özel hesap fiyatları

> Tablo numarası 1014. SQL adı: Business Central'da `[ŞİRKET ADI$Job G_L Account Price$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job G_L Account Price]`.

**Birincil anahtar:** `Job No.`, `Job Task No.`, `G/L Account No.`, `Currency Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Job No.` | Code | 20 | Proje numarası | 1 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 2 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 3 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 5 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 6 |
| `Unit Cost Factor` | Decimal |  | Birim maliyet çarpanı | 7 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 8 |
| `Unit Cost` | Decimal |  | Birim maliyet | 9 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı G/L Account | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Res. Journal Batch

Kaynak günlüğü grupları

> Tablo numarası 236. SQL adı: Business Central'da `[ŞİRKET ADI$Res_ Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Res_ Journal Batch]`.

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Reason Code` | Code | 10 | Neden kodu | 4 |
| `No. Series` | Code | 20 | Numara serisi | 5 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 6 |
| `Recurring` | Boolean |  | Yinelenen; FlowField, SQL'de yok, kaynağı Res. Journal Template | 22 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Res. Journal Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Res. Journal Template`](#res-journal-template) | Name ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Res. Journal Template

Kaynak günlüğü şablonları

> Tablo numarası 206. SQL adı: Business Central'da `[ŞİRKET ADI$Res_ Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Res_ Journal Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Test Report ID` | Integer |  | Deneme raporu numarası | 5 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `Posting Report ID` | Integer |  | Kayıt raporu numarası | 7 |
| `Force Posting Report` | Boolean |  | Kayıt raporunu zorunlu yazdır | 8 |
| `Source Code` | Code | 10 | Kaynak kodu | 10 |
| `Reason Code` | Code | 10 | Neden kodu | 11 |
| `Recurring` | Boolean |  | Yinelenen | 12 |
| `Test Report Caption` | Text | 250 | Deneme raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 13 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 14 |
| `Posting Report Caption` | Text | 250 | Kayıt raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 15 |
| `No. Series` | Code | 20 | Numara serisi | 16 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 17 |
| `Increment Batch Name` | Boolean |  | Grup adını artır | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Resource Cost

Eski fiyat yapısında kaynak maliyetleri

> Tablo numarası 202. SQL adı: Business Central'da `[ŞİRKET ADI$Resource Cost$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource Cost]`.

**Birincil anahtar:** `Type`, `Code`, `Work Type Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Option |  | Tür (0 Kaynak, 1 Kaynak grubu, 2 Hepsi) | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Work Type Code` | Code | 10 | İş türü kodu | 3 |
| `Cost Type` | Option |  | Maliyet türü (0 Sabit, 1 Yüzde ek, 2 Tutar ek) | 4 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 5 |
| `Unit Cost` | Decimal |  | Birim maliyet | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Resource`](#resource) | No. ile eşleşir; Type = Resource iken |
| `Code` | [`Resource Group`](#resource-group) | No. ile eşleşir; Type = Group(Resource) iken |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |

## Resource Price

Eski fiyat yapısında kaynak fiyatları

> Tablo numarası 201. SQL adı: Business Central'da `[ŞİRKET ADI$Resource Price$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource Price]`.

**Birincil anahtar:** `Type`, `Code`, `Work Type Code`, `Currency Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Option |  | Tür (0 Kaynak, 1 Kaynak grubu, 2 Hepsi) | 2 |
| `Code` | Code | 20 | Kod | 3 |
| `Work Type Code` | Code | 10 | İş türü kodu | 4 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 5 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Resource`](#resource) | No. ile eşleşir; Type = Resource iken |
| `Code` | [`Resource Group`](#resource-group) | No. ile eşleşir; Type = Group(Resource) iken |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Resource Price Change

Toplu kaynak fiyatı değişikliği satırları

> Tablo numarası 335. SQL adı: Business Central'da `[ŞİRKET ADI$Resource Price Change$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Resource Price Change]`.

**Birincil anahtar:** `Type`, `Code`, `Work Type Code`, `Currency Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Option |  | Tür (0 Kaynak, 1 Kaynak grubu, 2 Hepsi) | 2 |
| `Code` | Code | 20 | Kod | 3 |
| `Work Type Code` | Code | 10 | İş türü kodu | 4 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 5 |
| `Current Unit Price` | Decimal |  | Geçerli birim fiyat | 6 |
| `New Unit Price` | Decimal |  | Yeni birim satış fiyatı | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Resource`](#resource) | No. ile eşleşir; Type = Resource iken |
| `Code` | [`Resource Group`](#resource-group) | No. ile eşleşir; Type = Group(Resource) iken |
| `Work Type Code` | [`Work Type`](#work-type) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Time Sheet Comment Line

Zaman çizelgesi yorumları

> Tablo numarası 953. SQL adı: Business Central'da `[ŞİRKET ADI$Time Sheet Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Time Sheet Comment Line]`.

**Birincil anahtar:** `No.`, `Time Sheet Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |

## Time Sheet Detail Archive

Arşivlenen zaman çizelgesinin günlük saatleri

> Tablo numarası 956. SQL adı: Business Central'da `[ŞİRKET ADI$Time Sheet Detail Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Time Sheet Detail Archive]`.

**Birincil anahtar:** `Time Sheet No.`, `Time Sheet Line No.`, `Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Time Sheet No.` | Code | 20 | Zaman çizelgesi numarası | 1 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 2 |
| `Date` | Date |  | Tarih | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Kaynak, 2 Proje, 3 Servis, 4 Devamsızlık, 5 Montaj emri) | 4 |
| `Resource No.` | Code | 20 | Kaynak numarası | 5 |
| `Job No.` | Code | 20 | Proje numarası | 6 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 7 |
| `Cause of Absence Code` | Code | 10 | Devamsızlık nedeni kodu | 9 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Posted Quantity` | Decimal |  | Kaydedilen miktar | 16 |
| `Assembly Order No.` | Code | 20 | Montaj emri numarası | 18 |
| `Assembly Order Line No.` | Integer |  | Montaj emri satır numarası | 19 |
| `Status` | Enum |  | Durum (0 Açık, 1 Gönderildi, 2 Reddedildi, 3 Onaylandı) | 20 |
| `Posted` | Boolean |  | Kaydedildi | 23 |
| `Document No.` | Code | 20 | Belge numarası | 24 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 25 |
| `Service Order No.` | Code | 20 | Servis siparişi numarası | 13 |
| `Service Order Line No.` | Integer |  | Servis siparişi satır numarası | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Time Sheet No.` | [`Time Sheet Header Archive`](#time-sheet-header-archive) | No. ile eşleşir |
| `Resource No.` | [`Resource`](#resource) | No. ile eşleşir |
| `Job No.` | [`Job`](#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Cause of Absence Code` | [`Cause of Absence`](14-insan-kaynaklari.md#cause-of-absence) | Code ile eşleşir |
| `Assembly Order No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; Posted = false iken |
| `Service Order No.` | [`Service Header`](15-servis.md#service-header) | No. ile eşleşir; Posted = false iken |

## Time Sheet Cmt. Line Archive

Arşivlenen zaman çizelgesi yorumları

> Tablo numarası 957. SQL adı: Business Central'da `[ŞİRKET ADI$Time Sheet Cmt_ Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Time Sheet Cmt_ Line Archive]`.

**Birincil anahtar:** `No.`, `Time Sheet Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Time Sheet Line No.` | Integer |  | Zaman çizelgesi satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |

## User Time Register

Kullanıcıların günlük program kullanım süresi

> Tablo numarası 51. SQL adı: Business Central'da `[ŞİRKET ADI$User Time Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$User Time Register]`.

**Birincil anahtar:** `User ID`, `Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Code | 50 | Kullanıcı | 1 |
| `Date` | Date |  | Tarih | 2 |
| `Minutes` | Decimal |  | Çalışılan dakika | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
