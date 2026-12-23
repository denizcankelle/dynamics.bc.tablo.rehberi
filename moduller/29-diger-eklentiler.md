# Diğer Resmî Eklentiler Modülü

[← Ana sayfa](../README.md) · 84 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Withholding Tax Entry`](#withholding-tax-entry) | Stopaj hareketleri | 75 |
| [`Withholding Tax Posting Setup`](#withholding-tax-posting-setup) | Stopaj kayıt kurulumu: iş ve ürün grubuna göre oran ve hesaplar | 22 |
| [`Withholding Tax Group`](#withholding-tax-group) | Birden çok stopajı birleştiren gruplar | 3 |
| [`Withholding Tax Group Line`](#withholding-tax-group-line) | Stopaj grubunun bileşenleri | 6 |
| [`Wthldg. Tax Bus. Post. Group`](#wthldg-tax-bus-post-group) | Stopaj iş muhasebe grupları | 5 |
| [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Stopaj ürün muhasebe grupları | 2 |
| [`Withholding Tax Revenue Types`](#withholding-tax-revenue-types) | Stopaj gelir türleri | 3 |
| [`WHT Threshold Accumulator`](#wht-threshold-accumulator) | Satıcı bazında eşik için biriken tutarlar | 9 |
| [`Intrastat Report Header`](#intrastat-report-header) | Intrastat bildirimi başlıkları | 17 |
| [`Intrastat Report Line`](#intrastat-report-line) | Intrastat bildirimi satırları | 50 |
| [`Intrastat Report Setup`](#intrastat-report-setup) | Intrastat kurulumu (tek satır) | 40 |
| [`Intrastat Report Checklist`](#intrastat-report-checklist) | Intrastat bildiriminde dolu olması gereken alanlar | 7 |
| [`Service Declaration Header`](#service-declaration-header) | AB hizmet beyanı başlıkları | 10 |
| [`Service Declaration Line`](#service-declaration-line) | AB hizmet beyanı satırları | 15 |
| [`Service Declaration Setup`](#service-declaration-setup) | AB hizmet beyanı kurulumu (tek satır) | 13 |
| [`Service Transaction Type`](#service-transaction-type) | Hizmet işlem türleri | 2 |
| [`Statistical Account`](#statistical-account) | İstatistik hesapları (çalışan sayısı, metrekare gibi parasal olmayan) | 12 |
| [`Statistical Ledger Entry`](#statistical-ledger-entry) | İstatistik hesabı hareketleri | 21 |
| [`Statistical Acc. Journal Batch`](#statistical-acc-journal-batch) | İstatistik günlüğü grupları | 6 |
| [`Statistical Acc. Journal Line`](#statistical-acc-journal-line) | Kaydedilmemiş istatistik günlüğü satırları | 13 |
| [`Subcontractor Price`](#subcontractor-price) | Fasoncu fiyatları | 12 |
| [`Subcontractor WIP Ledger Entry`](#subcontractor-wip-ledger-entry) | Fasoncudaki yarı mamul hareketleri | 21 |
| [`Subc. Prod. Rtng. Comment`](#subc-prod-rtng-comment) | Fason üretim operasyonu yorumları | 8 |
| [`Subc. Routing Comment Line`](#subc-routing-comment-line) | Fason rota operasyonu yorumları | 6 |
| [`Subc. Standard Task Comment`](#subc-standard-task-comment) | Fason standart görev yorumları | 4 |
| [`Bank Deposit Header`](#bank-deposit-header) | Açık banka yatırma (toplu çek ve nakit) belgeleri | 23 |
| [`Posted Bank Deposit Header`](#posted-bank-deposit-header) | Kaydedilmiş banka yatırma başlıkları | 20 |
| [`Posted Bank Deposit Line`](#posted-bank-deposit-line) | Kaydedilmiş banka yatırma satırları | 19 |
| [`Bank Acc. Comment Line`](#bank-acc-comment-line) | Banka yatırma belgelerinin yorumları | 7 |
| [`Payment Practice Header`](#payment-practice-header) | Ödeme uygulamaları raporu başlıkları | 25 |
| [`Payment Practice Line`](#payment-practice-line) | Ödeme uygulamaları raporu satırları | 15 |
| [`Payment Practice Data`](#payment-practice-data) | Ödeme uygulamaları raporunun fatura bazında verisi | 19 |
| [`Payment Period`](#payment-period) | Ödeme süresi aralıkları (0-30, 31-60 gün) | 4 |
| [`Automatic Account Header`](#automatic-account-header) | Otomatik hesap dağıtımı grupları | 3 |
| [`Automatic Account Line`](#automatic-account-line) | Otomatik hesap dağıtımı satırları | 8 |
| [`Digital Voucher Setup`](#digital-voucher-setup) | Belge ekleme zorunluluğu açık mı (tek satır) | 2 |
| [`Digital Voucher Entry Setup`](#digital-voucher-entry-setup) | Kayıt türüne göre belge ekleme zorunluluğu | 5 |
| [`Voucher Entry Source Code`](#voucher-entry-source-code) | Belge zorunluluğunun uygulandığı kaynak kodları | 2 |
| [`G/L Entry Review Log`](#gl-entry-review-log) | İncelenen muhasebe kayıtlarının günlüğü | 7 |
| [`G/L Entry Review Setup`](#gl-entry-review-setup) | Muhasebe kaydı inceleme ayarı (tek satır) | 2 |
| [`Excise Tax Type`](#excise-tax-type) | Özel tüketim vergisi türleri | 6 |
| [`Excise Tax Rate`](#excise-tax-rate) | Özel tüketim vergisi oranları | 9 |
| [`Excise Tax Item/FA Rate`](#excise-tax-itemfa-rate) | Stok ve duran varlığa göre özel tüketim vergisi oranları | 6 |
| [`Item Excise Tax`](#item-excise-tax) | Stokun özel tüketim vergisi türleri | 5 |
| [`Excise Tax Entry Permission`](#excise-tax-entry-permission) | Vergi türünün uygulanacağı stok hareketleri | 3 |
| [`VAT Group Calculation`](#vat-group-calculation) | KDV grubu üyelerinin tutarları | 8 |
| [`Data Archive`](#data-archive) | Veri arşivleri (silinmeden önce saklanan kayıtlar) | 5 |
| [`Data Archive Table`](#data-archive-table) | Arşivdeki tabloların JSON biçiminde verisi | 9 |
| [`Data Archive Media Field`](#data-archive-media-field) | Arşivdeki resim ve dosyalar | 4 |
| [`Master Data Management Setup`](#master-data-management-setup) | Şirketler arası kart eşitleme kurulumu (tek satır) | 13 |
| [`Master Data Mgt. Coupling`](#master-data-mgt-coupling) | Kaynak şirket ile bu şirketteki kaydın bağı | 11 |
| [`Master Data Mgt. Subscriber`](#master-data-mgt-subscriber) | Kart verisini alan şirketler | 2 |
| [`Master Data Full Synch. R. Ln.`](#master-data-full-synch-r-ln) | Kart verilerinin ilk tam eşitleme durumu | 11 |
| [`Audit File Export Header`](#audit-file-export-header) | Denetim dosyası (SAF-T) oluşturma işleri | 20 |
| [`Audit File Export Line`](#audit-file-export-line) | Denetim dosyasının bölümleri | 15 |
| [`Audit File`](#audit-file) | Oluşan denetim dosyaları | 5 |
| [`Audit File Export Setup`](#audit-file-export-setup) | Denetim dosyası kurulumu (tek satır) | 11 |
| [`Audit File Export Format Setup`](#audit-file-export-format-setup) | Denetim dosyası biçimlerinin ayarları | 3 |
| [`Audit Export Data Type Setup`](#audit-export-data-type-setup) | Denetim dosyasında aktarılacak veri türleri | 4 |
| [`Standard Account`](#standard-account) | Resmî (standart) hesap planı hesapları | 5 |
| [`Standard Account Category`](#standard-account-category) | Standart hesap kategorileri | 4 |
| [`G/L Account Mapping Header`](#gl-account-mapping-header) | Standart hesap planına eşleme başlıkları | 10 |
| [`G/L Account Mapping Line`](#gl-account-mapping-line) | Ana hesabın standart hesap karşılığı | 7 |
| [`Transaction Storage Setup`](#transaction-storage-setup) | Kayıtları dış depoya aktarma ayarı (tek satır) | 3 |
| [`Transact. Storage Task Entry`](#transact-storage-task-entry) | Dış depoya aktarma işleri | 9 |
| [`Transact. Storage Table Entry`](#transact-storage-table-entry) | Dış depoya aktarmada tablo bazında durum | 8 |
| [`PowerBI Reports Setup`](#powerbi-reports-setup) | Hazır Power BI raporlarının kurulumu (tek satır) | 58 |
| [`PowerBI Flat Dim. Set Entry`](#powerbi-flat-dim-set-entry) | Power BI için tek satıra açılmış boyut kümeleri | 18 |
| [`Account Category`](#account-category) | Power BI raporunda ana hesap kategorisi eşlemesi | 3 |
| [`Working Day`](#working-day) | Power BI takviminde çalışma günleri | 3 |
| [`Data Search Setup (Table)`](#data-search-setup-table) | Veri aramasında aranan tablolar | 6 |
| [`Data Search Setup (Field)`](#data-search-setup-field) | Veri aramasında aranan alanlar | 5 |
| [`MS - Sales Forecast`](#ms---sales-forecast) | Stok bazında satış tahminleri | 6 |
| [`MS - Sales Forecast Parameter`](#ms---sales-forecast-parameter) | Satış tahmininin hesaplandığı ayarlar | 6 |
| [`MS - Sales Forecast Setup`](#ms---sales-forecast-setup) | Satış ve stok tahmini kurulumu (tek satır) | 15 |
| [`MS - PayPal Standard Account`](#ms---paypal-standard-account) | PayPal ödeme bağlantısı hesapları | 9 |
| [`MS - PayPal Standard Template`](#ms---paypal-standard-template) | PayPal ödeme bağlantısı şablonu | 9 |
| [`MS - PayPal Transaction`](#ms---paypal-transaction) | PayPal'dan bildirilen ödemeler | 17 |
| [`PEPPOL 3.0 Setup`](#peppol-30-setup) | PEPPOL 3.0 belge biçimi ayarı (tek satır) | 4 |
| [`Email Logging Setup`](#email-logging-setup) | E-postaları etkileşim olarak kaydetme ayarı (tek satır) | 8 |
| [`COHUB Enviroment`](#cohub-enviroment) | Company Hub'a bağlı ortamlar | 16 |
| [`COHUB Company Endpoint`](#cohub-company-endpoint) | Company Hub'daki şirketler | 6 |
| [`COHUB Group`](#cohub-group) | Company Hub şirket grupları | 2 |
| [`COHUB User Task`](#cohub-user-task) | Company Hub'da toplanan kullanıcı görevleri | 15 |

## Withholding Tax Entry

Stopaj hareketleri

> Tablo numarası 6788. SQL adı: `[ŞİRKET ADI$Withholding Tax Entry$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 2 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 6 |
| `Base` | Decimal |  | Stopaj matrahı | 8 |
| `Amount` | Decimal |  | Stopaj tutarı | 9 |
| `Withholding Tax Calc. Type` | Option |  | Stopaj hesaplama türü (0 Normal stopaj, 1 Tam stopaj) | 10 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Bill-to/Pay-to No.` | Code | 20 | Fatura kesilen müşteri veya ödeme yapılacak satıcı numarası | 12 |
| `User ID` | Code | 50 | Kullanıcı | 14 |
| `Source Code` | Code | 10 | Kaynak kodu | 15 |
| `Reason Code` | Code | 10 | Neden kodu | 16 |
| `Closed by Entry No.` | Integer |  | Kapatan kaydın numarası | 17 |
| `Closed` | Boolean |  | Kapandı | 18 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 19 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 21 |
| `Unrealized Amount` | Decimal |  | Gerçekleşmemiş stopaj tutarı | 22 |
| `Unrealized Base` | Decimal |  | Gerçekleşmemiş stopaj matrahı | 23 |
| `Remaining Unrealized Amount` | Decimal |  | Kalan gerçekleşmemiş stopaj tutarı | 24 |
| `Remaining Unrealized Base` | Decimal |  | Kalan gerçekleşmemiş stopaj matrahı | 25 |
| `External Document No.` | Code | 35 | Dış belge numarası | 26 |
| `Transaction Type` | Option |  | İşlem türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 27 |
| `No. Series` | Code | 20 | Numara serisi | 28 |
| `Unreal. Wthldg. Tax Entry No.` | Integer |  | Gerçekleşmemiş stopaj hareketi numarası | 29 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu | 30 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu | 31 |
| `Base (LCY)` | Decimal |  | Matrah, yerel para biriminde | 32 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 33 |
| `Unrealized Amount (LCY)` | Decimal |  | Gerçekleşmemiş stopaj tutarı, yerel para biriminde | 34 |
| `Unrealized Base (LCY)` | Decimal |  | Gerçekleşmemiş stopaj matrahı, yerel para biriminde | 35 |
| `Withholding Tax %` | Decimal |  | Stopaj oranı (%) | 36 |
| `Rem Unrealized Amount (LCY)` | Decimal |  | Kalan gerçekleşmemiş stopaj tutarı, yerel para biriminde | 37 |
| `Rem Unrealized Base (LCY)` | Decimal |  | Kalan gerçekleşmemiş stopaj matrahı, yerel para biriminde | 38 |
| `Withholding Tax Difference` | Decimal |  | Stopaj farkı | 39 |
| `Ship-to/Order Address Code` | Code | 10 | Sevk veya sipariş adresi kodu | 41 |
| `Document Date` | Date |  | Belge tarihi | 42 |
| `Actual Vendor No.` | Code | 20 | Asıl satıcı numarası | 44 |
| `Wthldg. Tax Certificate No.` | Code | 20 | Stopaj belgesi numarası | 45 |
| `Void Check` | Boolean |  | Çeki iptal edildi | 47 |
| `Original Document No.` | Code | 20 | İlk belge numarası | 48 |
| `Void Payment Entry No.` | Integer |  | İptal edilen ödeme hareketi | 49 |
| `Wthldg. Tax Report Line No` | Code | 20 | Stopaj raporu satır numarası | 50 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 52 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 53 |
| `Applies-to Entry No.` | Integer |  | Kapatılacak hareket numarası | 54 |
| `Withholding Tax Revenue Type` | Code | 10 | Stopaj gelir türü | 55 |
| `Settled` | Boolean |  | Mahsup edildi | 56 |
| `Payment Amount` | Decimal |  | Ödeme tutarı | 57 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 58 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 59 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 60 |
| `Rem Realized Amount` | Decimal |  | Kalan gerçekleşen stopaj tutarı | 61 |
| `Rem Realized Amount (LCY)` | Decimal |  | Kalan gerçekleşen stopaj tutarı, yerel para biriminde | 62 |
| `Rem Realized Base` | Decimal |  | Kalan gerçekleşen stopaj matrahı | 63 |
| `Rem Realized Base (LCY)` | Decimal |  | Kalan gerçekleşen stopaj matrahı, yerel para biriminde | 64 |
| `Prepayment` | Boolean |  | Ön ödeme (avans) | 65 |
| `Party Type` | Enum |  | Taraf türü (0 Satıcı, 1 Müşteri, 2 Çalışan) | 100 |
| `Employee No.` | Code | 20 | Çalışan numarası | 101 |
| `Empl. Ledger Entry No.` | Integer |  | Çalışan hareketi numarası | 102 |
| `Calculation Base` | Enum |  | Hesaplama matrahı (0 Brüt, 1 Net (brütleştirme)) | 103 |
| `Calculation Method` | Enum |  | Hesaplama yöntemi (0 Basit, 1 Bileşik) | 104 |
| `Component Order` | Integer |  | Bileşen sırası | 105 |
| `Threshold Base` | Enum |  | Eşik matrahı (0 Kayıt veya satır, 1 Belge, 2 Dönemde kategori, 3 Dönem toplamı) | 106 |
| `Threshold Evaluated` | Boolean |  | Eşik denetlendi | 107 |
| `Threshold Exceeded` | Boolean |  | Eşik aşıldı | 108 |
| `Period Start Date` | Date |  | Dönem başlangıcı | 109 |
| `Period End Date` | Date |  | Dönem bitişi | 110 |
| `WHT Group Code` | Code | 20 | Stopaj grubu kodu | 111 |
| `Taxable Base Amount` | Decimal |  | Vergiye tabi matrah tutarı | 112 |
| `Threshold Accum. Base Amount` | Decimal |  | Eşik için birikmiş matrah | 113 |
| `Threshold Prod. Post. Group` | Code | 20 | Eşiğin izlendiği stopaj ürün grubu | 114 |
| `Pymt. Disc. Diff. Base` | Decimal |  | Peşin iskontosu farkının matrahı | 28101 |
| `Pymt. Disc. Diff. Amount` | Decimal |  | Peşin iskontosu farkının tutarı | 28102 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Transaction Type = Purchase iken |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Transaction Type = Sale iken |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Closed by Entry No.` | [`Withholding Tax Entry`](#withholding-tax-entry) | Entry No. ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Unreal. Wthldg. Tax Entry No.` | [`Withholding Tax Entry`](#withholding-tax-entry) | Entry No. ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](#wthldg-tax-bus-post-group) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Code ile eşleşir |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Bill-to/Pay-to No.; Transaction Type = Purchase iken |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Bill-to/Pay-to No.; Transaction Type = Sale iken |
| `Withholding Tax Revenue Type` | [`Withholding Tax Revenue Types`](#withholding-tax-revenue-types) | Code ile eşleşir |
| `Reversed by Entry No.` | [`Withholding Tax Entry`](#withholding-tax-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Withholding Tax Entry`](#withholding-tax-entry) | Entry No. ile eşleşir |
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Party Type = Employee iken |
| `WHT Group Code` | [`Withholding Tax Group`](#withholding-tax-group) | Code ile eşleşir |
| `Threshold Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Code ile eşleşir |

## Withholding Tax Posting Setup

Stopaj kayıt kurulumu: iş ve ürün grubuna göre oran ve hesaplar

> Tablo numarası 6786. SQL adı: `[ŞİRKET ADI$Withholding Tax Posting Setup$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax uygulaması).

**Birincil anahtar:** `Wthldg. Tax Bus. Post. Group`, `Wthldg. Tax Prod. Post. Group`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu | 1 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu | 2 |
| `Withholding Tax %` | Decimal |  | Stopaj oranı (%) | 3 |
| `Prepaid Wthldg. Tax Acc. Code` | Code | 20 | Peşin ödenen (kesilen) stopaj hesabı | 4 |
| `Payable Wthldg. Tax Acc. Code` | Code | 20 | Ödenecek stopaj hesabı | 5 |
| `Wthldg. Tax Rep Line No Series` | Code | 20 | Stopaj raporu satır numarası serisi | 8 |
| `Revenue Type` | Code | 10 | Gelir türü | 9 |
| `Bal. Prepaid Account Type` | Option |  | Peşin ödenen stopajın karşı hesap türü (0 Banka hesabı, 1 Ana hesap) | 10 |
| `Bal. Prepaid Account No.` | Code | 20 | Peşin ödenen stopajın karşı hesabı | 11 |
| `Bal. Payable Account Type` | Option |  | Ödenecek stopajın karşı hesap türü (0 Banka hesabı, 1 Ana hesap) | 12 |
| `Bal. Payable Account No.` | Code | 20 | Ödenecek stopajın karşı hesabı | 13 |
| `Purch. Wthldg. Tax Adj. Acc No` | Code | 20 | Alış stopaj düzeltme hesabı | 20 |
| `Sales Wthldg. Tax Adj. Acc No` | Code | 20 | Satış stopaj düzeltme hesabı | 21 |
| `Sequence` | Integer |  | Sıra | 22 |
| `Realized Withholding Tax Type` | Option |  | Stopajın gerçekleştiği an (0 boş, 1 Fatura, 2 Ödeme, 3 Hangisi önceyse) | 23 |
| `Wthldg. Tax Min. Inv. Amount` | Decimal |  | Stopaj için en az fatura tutarı | 24 |
| `Wthldg. Tax Calculation Rule` | Option |  | En az tutarı karşılaştırma kuralı (0 Küçük, 1 Küçük veya eşit, 2 Eşit, 3 Büyük, 4 Büyük veya eşit) | 25 |
| `Calculation Base` | Enum |  | Hesaplama matrahı (0 Brüt, 1 Net (brütleştirme)) | 100 |
| `Calculation Method` | Enum |  | Hesaplama yöntemi (0 Basit, 1 Bileşik) | 101 |
| `WHT Threshold Base` | Enum |  | Eşiğin dayanağı (0 Kayıt veya satır, 1 Belge, 2 Dönemde kategori, 3 Dönem toplamı) | 102 |
| `WHT Threshold Period` | Enum |  | Eşiğin izlendiği dönem (0 boş, 1 Ay, 2 Çeyrek, 3 Yıl, 4 Mali dönem) | 103 |
| `Tax Amount Above Threshold` | Boolean |  | Yalnızca eşiği aşan tutardan kes | 104 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](#wthldg-tax-bus-post-group) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Code ile eşleşir |
| `Prepaid Wthldg. Tax Acc. Code` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payable Wthldg. Tax Acc. Code` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Wthldg. Tax Rep Line No Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Revenue Type` | [`Withholding Tax Revenue Types`](#withholding-tax-revenue-types) | Code ile eşleşir |
| `Bal. Prepaid Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Prepaid Account Type = Bank Account iken |
| `Bal. Prepaid Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Prepaid Account Type = G/L Account iken |
| `Bal. Payable Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Payable Account Type = Bank Account iken |
| `Bal. Payable Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Payable Account Type = G/L Account iken |
| `Purch. Wthldg. Tax Adj. Acc No` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Sales Wthldg. Tax Adj. Acc No` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Withholding Tax Group

Birden çok stopajı birleştiren gruplar

> Tablo numarası 6792. SQL adı: `[ŞİRKET ADI$Withholding Tax Group$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Party Applicability` | Enum |  | Uygulandığı taraf (0 Satıcı, 1 Müşteri, 2 Çalışan) | 3 |

## Withholding Tax Group Line

Stopaj grubunun bileşenleri

> Tablo numarası 6793. SQL adı: `[ŞİRKET ADI$Withholding Tax Group Line$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax uygulaması).

**Birincil anahtar:** `Group Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Group Code` | Code | 20 | Grup kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu | 3 |
| `Component Order` | Integer |  | Bileşen sırası | 4 |
| `Compound Base Includes` | Text | 250 | Matraha eklenen önceki bileşenler | 5 |
| `Description` | Text | 100 | Açıklama | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Group Code` | [`Withholding Tax Group`](#withholding-tax-group) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Code ile eşleşir |

## Wthldg. Tax Bus. Post. Group

Stopaj iş muhasebe grupları

> Tablo numarası 6784. SQL adı: `[ŞİRKET ADI$Wthldg_ Tax Bus_ Post_ Group$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 50 | Açıklama | 2 |
| `Party Applicability` | Enum |  | Uygulandığı taraf (0 Satıcı, 1 Müşteri, 2 Çalışan) | 100 |
| `Jurisdiction Code` | Code | 20 | Vergi idaresi kodu | 101 |
| `Default Certificate Type` | Code | 20 | Varsayılan stopaj belgesi türü | 102 |

## Wthldg. Tax Prod. Post. Group

Stopaj ürün muhasebe grupları

> Tablo numarası 6785. SQL adı: `[ŞİRKET ADI$Wthldg_ Tax Prod_ Post_ Group$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 50 | Açıklama | 2 |

## Withholding Tax Revenue Types

Stopaj gelir türleri

> Tablo numarası 6787. SQL adı: `[ŞİRKET ADI$Withholding Tax Revenue Types$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 50 | Açıklama | 2 |
| `Sequence` | Integer |  | Sıra | 3 |

## WHT Threshold Accumulator

Satıcı bazında eşik için biriken tutarlar

> Tablo numarası 6794. SQL adı: `[ŞİRKET ADI$WHT Threshold Accumulator$c31ee575-3fc7-4388-98ee-d75aa2fc5f87]` (Withholding Tax uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Employee No.` | Code | 20 | Çalışan numarası | 2 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu | 3 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu | 4 |
| `Threshold Base` | Enum |  | Eşik matrahı (0 Kayıt veya satır, 1 Belge, 2 Dönemde kategori, 3 Dönem toplamı) | 5 |
| `Period Start Date` | Date |  | Dönem başlangıcı | 6 |
| `Period End Date` | Date |  | Dönem bitişi | 7 |
| `Accumulated Base Amount` | Decimal |  | Birikmiş matrah tutarı | 8 |
| `Accumulated WHT Amount` | Decimal |  | Birikmiş stopaj tutarı | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](#wthldg-tax-bus-post-group) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](#wthldg-tax-prod-post-group) | Code ile eşleşir |

## Intrastat Report Header

Intrastat bildirimi başlıkları

> Tablo numarası 4811. SQL adı: `[ŞİRKET ADI$Intrastat Report Header$70912191-3c4c-49fc-a1de-bc6ea1ac9da6]` (Intrastat Core uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Status` | Enum |  | Durum (0 Açık, 1 Serbest bırakıldı) | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Reported` | Boolean |  | Raporlandı | 13 |
| `Statistics Period` | Code | 10 | İstatistik dönemi (YYAA) | 14 |
| `Amounts in Add. Currency` | Boolean |  | Tutarlar ek raporlama para biriminde | 15 |
| `Currency Identifier` | Code | 10 | Para birimi tanımlayıcısı | 16 |
| `No. Series` | Code | 20 | Numara serisi | 17 |
| `Arrivals Reported` | Boolean |  | Gelişler raporlandı | 18 |
| `Dispatches Reported` | Boolean |  | Gidişler raporlandı | 19 |
| `Type` | Enum |  | Tür (0 Alış, 1 Satış) | 20 |
| `Periodicity` | Enum |  | Raporlama sıklığı (0 Ay, 1 Çeyrek, 2 Yıl) | 21 |
| `File Disk No.` | Code | 20 | Dosya disk numarası | 22 |
| `Corrective Entry` | Boolean |  | Düzeltme kaydı | 23 |
| `EU Service` | Boolean |  | AB hizmeti | 24 |
| `Export Date` | Date |  | Dosya oluşturma tarihi | 25 |
| `Export Time` | Time |  | Dosya oluşturma saati | 26 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Intrastat Report Line

Intrastat bildirimi satırları

> Tablo numarası 4812. SQL adı: `[ŞİRKET ADI$Intrastat Report Line$70912191-3c4c-49fc-a1de-bc6ea1ac9da6]` (Intrastat Core uygulaması).

**Birincil anahtar:** `Intrastat No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Intrastat No.` | Code | 20 | Intrastat raporu numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Enum |  | Tür (0 Mal girişi, 1 Sevkiyat) | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Tariff No.` | Code | 20 | Gümrük tarife numarası | 5 |
| `Tariff Description` | Text | 250 | Tarife açıklaması | 6 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 7 |
| `Transaction Type` | Code | 10 | İşlem türü (Intrastat) | 8 |
| `Transport Method` | Code | 10 | Taşıma yöntemi (Intrastat) | 9 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Stok hareketi, 2 Proje hareketi, 3 Duran varlık hareketi) | 10 |
| `Source Entry No.` | Integer |  | Kaynak hareket numarası | 11 |
| `Net Weight` | Decimal |  | Net ağırlık | 12 |
| `Amount` | Decimal |  | Tutar | 13 |
| `Quantity` | Decimal |  | Miktar | 14 |
| `Cost Regulation %` | Decimal |  | Maliyet düzeltme oranı (%) | 15 |
| `Indirect Cost` | Decimal |  | Dolaylı maliyet | 16 |
| `Statistical Value` | Decimal |  | İstatistiki kıymet | 17 |
| `Document No.` | Code | 20 | Belge numarası | 18 |
| `Item No.` | Code | 20 | Stok numarası | 19 |
| `Item Name` | Text | 100 | Ürün adı | 20 |
| `Total Weight` | Decimal |  | Toplam ağırlık | 21 |
| `Supplementary Units` | Boolean |  | Ek ölçü birimi istenir | 22 |
| `Internal Ref. No.` | Text | 10 | İç referans numarası | 23 |
| `Country/Region of Origin Code` | Code | 10 | Menşe ülke/bölge kodu | 24 |
| `Entry/Exit Point` | Code | 10 | Giriş/çıkış noktası | 25 |
| `Area` | Code | 10 | Alan (Intrastat) | 26 |
| `Transaction Specification` | Code | 10 | İşlem ayrıntısı (Intrastat) | 27 |
| `Shpt. Method Code` | Code | 10 | Teslim şekli kodu | 28 |
| `Partner VAT ID` | Text | 50 | Karşı tarafın vergi numarası | 29 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 30 |
| `Counterparty` | Boolean |  | Karşı taraf | 31 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 32 |
| `Suppl. Conversion Factor` | Decimal |  | Ek ölçü birimi çevrim katsayısı | 33 |
| `Suppl. Unit of Measure` | Text | 10 | Ek ölçü birimi | 34 |
| `Supplementary Quantity` | Decimal |  | Ek ölçü birimindeki miktar | 35 |
| `Statistical System` | Enum |  | İstatistiki rejim (0 boş, 1 Son varış, 2 Geçici varış, 3 Geçici varış ve işleme, 4 İade, 5 İade ve işleme) | 36 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 37 |
| `Source Currency Amount` | Decimal |  | Kaynak para biriminde tutar | 38 |
| `Corrective entry` | Boolean |  | Düzeltme kaydı | 39 |
| `Group Code` | Code | 10 | Grup kodu | 40 |
| `Statistics Period` | Code | 10 | İstatistik dönemi (YYAA) | 41 |
| `Reference Period` | Code | 10 | Düzeltilen dönem | 42 |
| `Payment Method` | Code | 10 | Ödeme yöntemi | 43 |
| `Corrected Intrastat Report No.` | Code | 20 | Düzeltilen Intrastat raporu | 44 |
| `Country/Region of Payment Code` | Code | 10 | Ödemenin yapıldığı ülke/bölge kodu | 45 |
| `Progressive No.` | Code | 5 | Ardışık numara | 46 |
| `Obligation Level` | Code | 20 | Yükümlülük düzeyi | 47 |
| `Corrected Document No.` | Code | 20 | Düzeltilen belge numarası | 48 |
| `Record ID Filter` | Text | 250 | Kaydın RecordID değeri süzgeci | 100 |
| `Intrastat Country/Region Code` | Code | 10 | Intrastat ülke/bölge kodu | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Intrastat No.` | [`Intrastat Report Header`](#intrastat-report-header) | No. ile eşleşir |
| `Tariff No.` | [`Tariff Number`](08-stok.md#tariff-number) | No. ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Transaction Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Source Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir; Source Type = Item Entry iken |
| `Source Entry No.` | [`Job Ledger Entry`](12-proje-kaynak.md#job-ledger-entry) | Entry No. ile eşleşir; Source Type = Job Entry iken |
| `Source Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Entry No. ile eşleşir; Source Type = FA Entry iken |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Source Type = Item Entry iken |
| `Item No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = FA Entry iken |
| `Country/Region of Origin Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Entry/Exit Point` | [`Entry/Exit Point`](20-genel.md#entryexit-point) | Code ile eşleşir |
| `Area` | [`Area`](20-genel.md#area) | Code ile eşleşir |
| `Transaction Specification` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Shpt. Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Suppl. Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Payment Method` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Country/Region of Payment Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Intrastat Report Setup

Intrastat kurulumu (tek satır)

> Tablo numarası 4810. SQL adı: `[ŞİRKET ADI$Intrastat Report Setup$70912191-3c4c-49fc-a1de-bc6ea1ac9da6]` (Intrastat Core uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Report Receipts` | Boolean |  | Girişleri raporla | 2 |
| `Report Shipments` | Boolean |  | Sevkiyatları raporla | 3 |
| `Default Trans. - Purchase` | Code | 10 | Alışta varsayılan işlem türü | 4 |
| `Default Trans. - Return` | Code | 10 | İadede varsayılan işlem türü | 5 |
| `Intrastat Contact Type` | Enum |  | Bildirim sorumlusunun türü (0 boş, 1 İlgili kişi, 2 Satıcı) | 6 |
| `Intrastat Contact No.` | Code | 20 | Bildirim sorumlusunun numarası | 7 |
| `Cust. VAT No. on File` | Enum |  | Dosyada müşteri vergi numarasının biçimi (0 Vergi numarası, 1 AB ülke kodu + vergi numarası, 2 AB ülke kodu olmadan vergi numarası) | 9 |
| `Vend. VAT No. on File` | Enum |  | Dosyada satıcı vergi numarasının biçimi (0 Vergi numarası, 1 AB ülke kodu + vergi numarası, 2 AB ülke kodu olmadan vergi numarası) | 10 |
| `Company VAT No. on File` | Enum |  | Dosyada şirket vergi numarasının biçimi (0 Vergi numarası, 1 AB ülke kodu + vergi numarası, 2 AB ülke kodu olmadan vergi numarası) | 11 |
| `Default Trans. Spec. Code` | Code | 10 | Varsayılan işlem ayrıntısı kodu | 12 |
| `Default Trans. Spec. Ret. Code` | Code | 10 | İadede varsayılan işlem ayrıntısı kodu | 13 |
| `Intrastat Nos.` | Code | 20 | Intrastat numara serisi | 14 |
| `Split Files` | Boolean |  | Geliş ve gidişi ayrı dosyaya yaz | 15 |
| `Zip Files` | Boolean |  | Dosyaları sıkıştır (zip) | 16 |
| `Data Exch. Def. Code` | Code | 20 | Veri alışverişi tanımı kodu | 17 |
| `Data Exch. Def. Name` | Text | 100 | Veri alışverişi tanımı adı; FlowField, SQL'de yok, kaynağı Data Exch. Def | 18 |
| `Data Exch. Def. Code - Receipt` | Code | 20 | Giriş dosyasının veri tanımı kodu | 19 |
| `Data Exch. Def. Name - Receipt` | Text | 100 | Giriş dosyasının veri tanımı adı; FlowField, SQL'de yok, kaynağı Data Exch. Def | 20 |
| `Data Exch. Def. Code - Shpt.` | Code | 20 | Sevkiyat dosyasının veri tanımı kodu | 21 |
| `Data Exch. Def. Name - Shpt.` | Text | 100 | Sevkiyat dosyasının veri tanımı adı; FlowField, SQL'de yok, kaynağı Data Exch. Def | 22 |
| `Shipments Based On` | Enum |  | Sevkiyat ülkesinin alındığı adres (0 Sipariş müşterisinin ülkesi, 1 Fatura müşterisinin ülkesi, 2 Sevk ülkesi) | 23 |
| `Def. Private Person VAT No.` | Text | 50 | Gerçek kişi için varsayılan vergi numarası | 25 |
| `Def. 3-Party Trade VAT No.` | Text | 50 | Üçlü ticaret için varsayılan vergi numarası | 26 |
| `Def. VAT for Unknown State` | Text | 50 | Bilinmeyen durumda varsayılan vergi numarası | 27 |
| `Def. Country/Region Code` | Code | 10 | Varsayılan ülke/bölge kodu; FlowField, SQL'de yok, kaynağı Company Information | 28 |
| `Suppl. Units Weight` | Enum |  | Ek birimli üründe ağırlık raporu (0 boş, 1 Ağırlık) | 29 |
| `Get Partner VAT For` | Enum |  | Karşı tarafın vergi numarası hangi yönde istenir (0 Sevkiyat, 1 Mal girişi, 2 İkisi) | 30 |
| `Include Drop Shipment` | Boolean |  | Doğrudan sevkiyatı dahil et | 31 |
| `Def. Country Code for Item Tr.` | Enum |  | İzlemeli stokta varsayılan ülke kodu (0 boş, 1 Satınalma belgesi) | 32 |
| `Sales VAT No. Based On` | Enum |  | Satışta vergi numarasının kaynağı (0 Sipariş müşterisi, 1 Fatura müşterisi, 2 Belge) | 33 |
| `Purchase VAT No. Based On` | Enum |  | Alışta vergi numarasının kaynağı (0 Sipariş verilen satıcı, 1 Ödeme yapılacak satıcı, 2 Belge) | 34 |
| `Project VAT No. Based On` | Enum |  | Projede vergi numarasının kaynağı (0 Sipariş müşterisi, 1 Fatura müşterisi) | 35 |
| `Sales Intrastat Info Based On` | Enum |  | Satışta Intrastat bilgisinin kaynağı (0 Sipariş müşterisi, 1 Fatura müşterisi) | 36 |
| `Purch. Intrastat Info Based On` | Enum |  | Alışta Intrastat bilgisinin kaynağı (0 Sipariş verilen satıcı, 1 Ödeme yapılacak satıcı) | 37 |
| `Transaction Type Mandatory` | Boolean |  | İşlem türü zorunlu | 38 |
| `Transaction Spec. Mandatory` | Boolean |  | İşlem ayrıntısı zorunlu | 39 |
| `Transport Method Mandatory` | Boolean |  | Taşıma yöntemi zorunlu | 40 |
| `Shipment Method Mandatory` | Boolean |  | Teslim şekli zorunlu | 41 |
| `Max. No. of Lines in File` | Integer |  | Dosyadaki en çok satır sayısı | 42 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default Trans. - Purchase` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Default Trans. - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Intrastat Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir; Intrastat Contact Type = Contact iken |
| `Intrastat Contact No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Intrastat Contact Type = Vendor iken |
| `Default Trans. Spec. Code` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Default Trans. Spec. Ret. Code` | [`Transaction Specification`](20-genel.md#transaction-specification) | Code ile eşleşir |
| `Intrastat Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Data Exch. Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |
| `Data Exch. Def. Code - Receipt` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |
| `Data Exch. Def. Code - Shpt.` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |

## Intrastat Report Checklist

Intrastat bildiriminde dolu olması gereken alanlar

> Tablo numarası 4813. SQL adı: `[ŞİRKET ADI$Intrastat Report Checklist$70912191-3c4c-49fc-a1de-bc6ea1ac9da6]` (Intrastat Core uygulaması).

**Birincil anahtar:** `Field No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Field No.` | Integer |  | Alan numarası | 1 |
| `Field Name` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 2 |
| `Filter Expression` | Text | 1024 | Süzgeç ifadesi | 3 |
| `Record View String` | Text | 1024 | Saklanan süzgeç | 4 |
| `Reversed Filter Expression` | Boolean |  | Süzgecin tersini uygula | 5 |
| `Must Be Blank For Filter Expr.` | Text | 1024 | Boş kalması gereken durumun süzgeci | 6 |
| `Must Be Blank Rec. View String` | Text | 1024 | Boş kalması gereken durumun saklanan süzgeci | 7 |

## Service Declaration Header

AB hizmet beyanı başlıkları

> Tablo numarası 5023. SQL adı: `[ŞİRKET ADI$Service Declaration Header$e2ae191d-8829-44c3-a373-3749a2742d4d]` (Service Declaration uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Config. Code` | Code | 20 | Yapılandırma kodu | 2 |
| `Starting Date` | Date |  | Başlangıç tarihi | 50 |
| `Ending Date` | Date |  | Bitiş tarihi | 51 |
| `No. Series` | Code | 20 | Numara serisi | 100 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 101 |
| `Reported` | Boolean |  | Raporlandı | 102 |
| `Status` | Enum |  | Durum (0 Açık, 1 Serbest bırakıldı) | 103 |
| `Export Date` | Date |  | Dosya oluşturma tarihi | 104 |
| `Export Time` | Time |  | Dosya oluşturma saati | 105 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Config. Code` | [`VAT Reports Configuration`](17-kdv-vergi.md#vat-reports-configuration) | VAT Report Version ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Service Declaration Line

AB hizmet beyanı satırları

> Tablo numarası 5024. SQL adı: `[ŞİRKET ADI$Service Declaration Line$e2ae191d-8829-44c3-a373-3749a2742d4d]` (Service Declaration uygulaması).

**Birincil anahtar:** `Service Declaration No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Service Declaration No.` | Code | 20 | Hizmet beyanı numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Service Transaction Code` | Code | 20 | Hizmet işlem türü kodu | 5 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 6 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 7 |
| `Sales Amount` | Decimal |  | Satış tutarı | 8 |
| `Purchase Amount` | Decimal |  | Alış tutarı | 9 |
| `Sales Amount (LCY)` | Decimal |  | Satış tutarı, yerel para biriminde | 10 |
| `Purchase Amount (LCY)` | Decimal |  | Alış tutarı, yerel para biriminde | 11 |
| `Item Charge No.` | Code | 20 | Ek maliyet numarası | 12 |
| `VAT Reg. No.` | Text | 50 | Vergi numarası | 15 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 30 |
| `Document Type` | Enum |  | Belge türü | 31 |
| `Document No.` | Code | 20 | Belge numarası | 32 |
| `Description` | Text | 100 | Açıklama | 34 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service Declaration No.` | [`Service Declaration Header`](#service-declaration-header) | No. ile eşleşir |
| `Service Transaction Code` | [`Service Transaction Type`](#service-transaction-type) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Item Charge No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir |

## Service Declaration Setup

AB hizmet beyanı kurulumu (tek satır)

> Tablo numarası 5010. SQL adı: `[ŞİRKET ADI$Service Declaration Setup$e2ae191d-8829-44c3-a373-3749a2742d4d]` (Service Declaration uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Integer |  | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Declaration No. Series` | Code | 20 | Hizmet beyanı numara serisi | 2 |
| `Report Item Charges` | Boolean |  | Ek maliyetleri raporla | 3 |
| `Sell-To/Bill-To Customer No.` | Enum |  | Müşterinin alınacağı alan (0 Fatura müşterisi/ödeme satıcısı, 1 Sipariş müşterisi/satıcısı) | 5 |
| `Buy-From/Pay-To Vendor No.` | Enum |  | Satıcının alınacağı alan (0 Fatura müşterisi/ödeme satıcısı, 1 Sipariş müşterisi/satıcısı) | 6 |
| `Data Exch. Def. Code` | Code | 20 | Veri alışverişi tanımı kodu | 7 |
| `Enable VAT Registration No.` | Boolean |  | Vergi numarasını kullan | 8 |
| `Enable Serv. Trans. Types` | Boolean |  | Hizmet işlem türlerini kullan | 9 |
| `Show Serv. Decl. Overview` | Boolean |  | Hizmet beyanı özetini göster | 10 |
| `Cust. VAT Reg. No. Type` | Enum |  | Müşteri vergi numarasının biçimi (0 Vergi numarası, 1 Ülke kodu + vergi numarası, 2 Ülke kodu olmadan vergi numarası) | 11 |
| `Vend. VAT Reg. No. Type` | Enum |  | Satıcı vergi numarasının biçimi (0 Vergi numarası, 1 Ülke kodu + vergi numarası, 2 Ülke kodu olmadan vergi numarası) | 12 |
| `Def. Private Person VAT No.` | Text | 50 | Gerçek kişi için varsayılan vergi numarası | 13 |
| `Def. Customer/Vendor VAT No.` | Text | 50 | Varsayılan müşteri/satıcı vergi numarası | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Declaration No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Data Exch. Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |

## Service Transaction Type

Hizmet işlem türleri

> Tablo numarası 5011. SQL adı: `[ŞİRKET ADI$Service Transaction Type$e2ae191d-8829-44c3-a373-3749a2742d4d]` (Service Declaration uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |

## Statistical Account

İstatistik hesapları (çalışan sayısı, metrekare gibi parasal olmayan)

> Tablo numarası 2632. SQL adı: `[ŞİRKET ADI$Statistical Account$ea130081-c669-460f-a5f4-5dde14f03131]` (Statistical Accounts uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 6 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 7 |
| `Blocked` | Boolean |  | Bloke | 13 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 28 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 29 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 30 |
| `Balance at Date` | Decimal |  | Tarih itibarıyla bakiye; FlowField, SQL'de yok, kaynağı Statistical Ledger Entry | 31 |
| `Net Change` | Decimal |  | Dönem net değişimi; FlowField, SQL'de yok, kaynağı Statistical Ledger Entry | 32 |
| `Balance` | Decimal |  | Bakiye; FlowField, SQL'de yok, kaynağı Statistical Ledger Entry | 36 |
| `Dimension Set ID Filter` | Integer |  | Boyut kümesi numarası süzgeci; FlowFilter, SQL'de yok | 400 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |

## Statistical Ledger Entry

İstatistik hesabı hareketleri

> Tablo numarası 2633. SQL adı: `[ŞİRKET ADI$Statistical Ledger Entry$ea130081-c669-460f-a5f4-5dde14f03131]` (Statistical Accounts uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Statistical Account No.` | Code | 20 | İstatistik hesabı numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Amount` | Decimal |  | Tutar | 17 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 23 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 24 |
| `User ID` | Code | 50 | Kullanıcı | 27 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 46 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 52 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 73 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 74 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 75 |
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
| `Statistical Account No.` | [`Statistical Account`](#statistical-account) | No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Reversed by Entry No.` | [`Statistical Ledger Entry`](#statistical-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Statistical Ledger Entry`](#statistical-ledger-entry) | Entry No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Statistical Acc. Journal Batch

İstatistik günlüğü grupları

> Tablo numarası 2630. SQL adı: `[ŞİRKET ADI$Statistical Acc_ Journal Batch$ea130081-c669-460f-a5f4-5dde14f03131]` (Statistical Accounts uygulaması).

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Statistical Account No.` | Code | 20 | İstatistik hesabı numarası | 10 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Statistical Acc. Journal Line | 40 |
| `Statistical Account Name` | Text | 100 | İstatistik hesabı adı; FlowField, SQL'de yok, kaynağı Statistical Account | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Statistical Account No.` | [`Statistical Account`](#statistical-account) | No. ile eşleşir |

## Statistical Acc. Journal Line

Kaydedilmemiş istatistik günlüğü satırları

> Tablo numarası 2631. SQL adı: `[ŞİRKET ADI$Statistical Acc_ Journal Line$ea130081-c669-460f-a5f4-5dde14f03131]` (Statistical Accounts uygulaması).

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Statistical Account No.` | Code | 20 | İstatistik hesabı numarası | 10 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Amount` | Decimal |  | Tutar | 13 |
| `Amount Change` | Decimal |  | Tutardaki değişiklik; FlowField, SQL'de yok, kaynağı Statistical Acc. Journal Line | 14 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 24 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 25 |
| `Statistical Account Name` | Text | 100 | İstatistik hesabı adı; FlowField, SQL'de yok, kaynağı Statistical Account | 50 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Statistical Account No.` | [`Statistical Account`](#statistical-account) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Subcontractor Price

Fasoncu fiyatları

> Tablo numarası 20500. SQL adı: `[ŞİRKET ADI$Subcontractor Price$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting uygulaması).

**Birincil anahtar:** `Vendor No.`, `Item No.`, `Work Center No.`, `Variant Code`, `Standard Task Code`, `Starting Date`, `Unit of Measure Code`, `Minimum Quantity`, `Currency Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Vendor No.` | Code | 20 | Satıcı numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 3 |
| `Variant Code` | Code | 10 | Varyant kodu | 4 |
| `Standard Task Code` | Code | 10 | Standart görev kodu | 5 |
| `Starting Date` | Date |  | Başlangıç tarihi | 6 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 7 |
| `Minimum Quantity` | Decimal |  | En az miktar | 8 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 9 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 10 |
| `Minimum Amount` | Decimal |  | En az tutar | 20 |
| `Ending Date` | Date |  | Bitiş tarihi | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Standard Task Code` | [`Standard Task`](10-uretim.md#standard-task) | Code ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Subcontractor WIP Ledger Entry

Fasoncudaki yarı mamul hareketleri

> Tablo numarası 20560. SQL adı: `[ŞİRKET ADI$Subcontractor WIP Ledger Entry$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Variant Code` | Code | 10 | Varyant kodu | 3 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Entry Type` | Enum |  | Hareket türü (0 Artı düzeltme, 1 Eksi düzeltme) | 6 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 7 |
| `Base Unit of Measure` | Code | 10 | Temel ölçü birimi | 8 |
| `Document Type` | Enum |  | Belge türü (0 Transfer siparişi, 1 Düzeltme (elle), 2 Düzeltme (üretim emri kapanışı)) | 9 |
| `Document No.` | Code | 20 | Belge numarası | 10 |
| `Document Line No.` | Integer |  | Belge satır numarası | 11 |
| `Prod. Order Status` | Enum |  | Üretim emri durumu (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 12 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 13 |
| `Prod. Order Line No.` | Integer |  | Üretim emri satır numarası | 14 |
| `Routing No.` | Code | 20 | Rota numarası | 15 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 16 |
| `Operation No.` | Code | 10 | Operasyon numarası | 17 |
| `Work Center No.` | Code | 20 | İş merkezi numarası | 18 |
| `Description` | Text | 100 | Açıklama | 19 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 20 |
| `In Transit` | Boolean |  | Yolda | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Base Unit of Measure` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; Status = Prod. Order Status |
| `Prod. Order Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Status = Prod. Order Status; Prod. Order No. = Prod. Order No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Routing Reference No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Routing Reference No. ile eşleşir; Status = Prod. Order Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Status = Prod. Order Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |
| `Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir |

## Subc. Prod. Rtng. Comment

Fason üretim operasyonu yorumları

> Tablo numarası 20574. SQL adı: `[ŞİRKET ADI$Subc_ Prod_ Rtng_ Comment$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting uygulaması).

**Birincil anahtar:** `Status`, `Prod. Order No.`, `Routing Reference No.`, `Routing No.`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Status` | Enum |  | Durum (0 Benzetim, 1 Planlandı, 2 Kesin planlandı, 3 Serbest bırakıldı, 4 Bitti) | 1 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 2 |
| `Routing Reference No.` | Integer |  | Rota referans numarası | 4 |
| `Routing No.` | Code | 20 | Rota numarası | 5 |
| `Operation No.` | Code | 10 | Operasyon numarası | 6 |
| `Line No.` | Integer |  | Satır numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; Status = Status |
| `Routing Reference No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Routing Reference No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No.; Operation No. = Operation No. |
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Operation No.` | [`Prod. Order Routing Line`](10-uretim.md#prod-order-routing-line) | Operation No. ile eşleşir; Status = Status; Prod. Order No. = Prod. Order No.; Routing No. = Routing No. |

## Subc. Routing Comment Line

Fason rota operasyonu yorumları

> Tablo numarası 20573. SQL adı: `[ŞİRKET ADI$Subc_ Routing Comment Line$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting uygulaması).

**Birincil anahtar:** `Routing No.`, `Version Code`, `Operation No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Routing No.` | Code | 20 | Rota numarası | 1 |
| `Version Code` | Code | 20 | Sürüm kodu | 2 |
| `Operation No.` | Code | 10 | Operasyon numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Routing No.` | [`Routing Header`](10-uretim.md#routing-header) | No. ile eşleşir |
| `Version Code` | [`Routing Version`](10-uretim.md#routing-version) | Version Code ile eşleşir; Routing No. = Routing No. |
| `Operation No.` | [`Routing Line`](10-uretim.md#routing-line) | Operation No. ile eşleşir; Routing No. = Routing No.; Version Code = Version Code |

## Subc. Standard Task Comment

Fason standart görev yorumları

> Tablo numarası 20572. SQL adı: `[ŞİRKET ADI$Subc_ Standard Task Comment$1f32a50d-0057-4b95-b5df-cc04d7e89470]` (Subcontracting uygulaması).

**Birincil anahtar:** `Standard Task Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Task Code` | Code | 10 | Standart görev kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Standard Task Code` | [`Standard Task`](10-uretim.md#standard-task) | Code ile eşleşir |

## Bank Deposit Header

Açık banka yatırma (toplu çek ve nakit) belgeleri

> Tablo numarası 1690. SQL adı: `[ŞİRKET ADI$Bank Deposit Header$7a129d06-5fd6-4fb6-b82b-0bf539c779d0]` (Bank Deposits uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Total Deposit Amount` | Decimal |  | Yatırılan toplam tutar | 6 |
| `Document Date` | Date |  | Belge tarihi | 7 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 8 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 9 |
| `Bank Acc. Posting Group` | Code | 20 | Banka hesabı muhasebe grubu | 10 |
| `Language Code` | Code | 10 | Dil kodu | 11 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 12 |
| `Reason Code` | Code | 10 | Neden kodu | 13 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 14 |
| `No. Series` | Code | 20 | Numara serisi | 15 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 16 |
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 17 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 18 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Bank Acc. Comment Line | 21 |
| `Total Deposit Lines` | Decimal |  | Satırların toplamı; FlowField, SQL'de yok, kaynağı Gen. Journal Line | 22 |
| `Post as Lump Sum` | Boolean |  | Tek tutar olarak kaydet | 23 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 24 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bank Acc. Posting Group` | [`Bank Account Posting Group`](04-banka-odeme.md#bank-account-posting-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Posted Bank Deposit Header

Kaydedilmiş banka yatırma başlıkları

> Tablo numarası 1691. SQL adı: `[ŞİRKET ADI$Posted Bank Deposit Header$7a129d06-5fd6-4fb6-b82b-0bf539c779d0]` (Bank Deposits uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Total Deposit Amount` | Decimal |  | Yatırılan toplam tutar | 6 |
| `Document Date` | Date |  | Belge tarihi | 7 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 8 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 9 |
| `Bank Acc. Posting Group` | Code | 20 | Banka hesabı muhasebe grubu | 10 |
| `Language Code` | Code | 10 | Dil kodu | 11 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 12 |
| `Reason Code` | Code | 10 | Neden kodu | 13 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 14 |
| `No. Series` | Code | 20 | Numara serisi | 15 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 16 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Bank Acc. Comment Line | 21 |
| `Total Deposit Lines` | Decimal |  | Satırların toplamı; FlowField, SQL'de yok, kaynağı Posted Bank Deposit Line | 22 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 24 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bank Acc. Posting Group` | [`Bank Account Posting Group`](04-banka-odeme.md#bank-account-posting-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Posted Bank Deposit Line

Kaydedilmiş banka yatırma satırları

> Tablo numarası 1692. SQL adı: `[ŞİRKET ADI$Posted Bank Deposit Line$7a129d06-5fd6-4fb6-b82b-0bf539c779d0]` (Bank Deposits uygulaması).

**Birincil anahtar:** `Bank Deposit No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Deposit No.` | Code | 20 | Banka yatırma numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Account Type` | Enum |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 3 |
| `Account No.` | Code | 20 | Hesap numarası | 4 |
| `Document Date` | Date |  | Belge tarihi | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 6 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 9 |
| `Amount` | Decimal |  | Tutar | 10 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 11 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 12 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 13 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 14 |
| `Bank Account Ledger Entry No.` | Integer |  | Banka hareketi numarası | 15 |
| `Entry No.` | Integer |  | Kayıt numarası | 16 |
| `External Document No.` | Code | 35 | Dış belge numarası | 17 |
| `Reason Code` | Code | 10 | Neden kodu | 18 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Deposit No.` | [`Posted Bank Deposit Header`](#posted-bank-deposit-header) | No. ile eşleşir |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir; Account Type = Customer iken |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir; Account Type = Vendor iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bank Account Ledger Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Entry No. ile eşleşir |
| `Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir; Account Type = G/L Account iken |
| `Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Entry No. ile eşleşir; Account Type = Customer iken |
| `Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Entry No. ile eşleşir; Account Type = Vendor iken |
| `Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Entry No. ile eşleşir; Account Type = Bank Account iken |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Bank Acc. Comment Line

Banka yatırma belgelerinin yorumları

> Tablo numarası 1693. SQL adı: `[ŞİRKET ADI$Bank Acc_ Comment Line$7a129d06-5fd6-4fb6-b82b-0bf539c779d0]` (Bank Deposits uygulaması).

**Birincil anahtar:** `Table Name`, `Bank Account No.`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Option |  | Tablo adı (0 Banka mutabakatı, 1 Kaydedilmiş banka mutabakatı, 2 Banka yatırma, 3 Kaydedilmiş banka yatırma) | 1 |
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Date` | Date |  | Tarih | 5 |
| `Code` | Code | 10 | Kod | 6 |
| `Comment` | Text | 80 | Yorum | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir |
| `No.` | [`Bank Acc. Reconciliation`](04-banka-odeme.md#bank-acc-reconciliation) | Statement No. ile eşleşir; Bank Account No. = Bank Account No.; Table Name = Bank Rec. iken |
| `No.` | [`Bank Account Statement`](04-banka-odeme.md#bank-account-statement) | Statement No. ile eşleşir; Bank Account No. = Bank Account No.; Table Name = Posted Bank Rec. iken |
| `No.` | [`Bank Deposit Header`](#bank-deposit-header) | No. ile eşleşir; Table Name = Bank Deposit Header iken |
| `No.` | [`Posted Bank Deposit Header`](#posted-bank-deposit-header) | No. ile eşleşir; Table Name = Posted Bank Deposit Header iken |

## Payment Practice Header

Ödeme uygulamaları raporu başlıkları

> Tablo numarası 687. SQL adı: `[ŞİRKET ADI$Payment Practice Header$64977288-facd-4b48-aaaa-bb0e288edfb3]` (Payment Practices uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Starting Date` | Date |  | Başlangıç tarihi | 2 |
| `Ending Date` | Date |  | Bitiş tarihi | 3 |
| `Aggregation Type` | Enum |  | Gruplama (1 Dönem, 2 Şirket büyüklüğü) | 4 |
| `Header Type` | Enum |  | Kapsam (1 Satıcı, 2 Müşteri, 3 Satıcı ve müşteri) | 5 |
| `Average Agreed Payment Period` | Integer |  | Kararlaştırılan ortalama ödeme süresi | 6 |
| `Average Actual Payment Period` | Integer |  | Gerçekleşen ortalama ödeme süresi | 7 |
| `Pct Paid on Time` | Decimal |  | Zamanında ödenen oran (%) | 8 |
| `Generated On` | DateTime |  | Oluşturma tarihi | 9 |
| `Generated By` | Code | 20 | Oluşturan kullanıcı | 10 |
| `Lines Exist` | Boolean |  | Satır var; FlowField, SQL'de yok, kaynağı Payment Practice Line | 11 |
| `Modified Manually` | Boolean |  | Elle değiştirildi | 12 |
| `Reporting Scheme` | Enum |  | Raporlama düzeni (0 Standart, 1 İtiraz ve alıkoyma, 2 Küçük işletme) | 15 |
| `Total Number of Payments` | Integer |  | Toplam ödeme sayısı | 20 |
| `Total Amount of Payments` | Decimal |  | Toplam ödeme tutarı | 21 |
| `Total Amt. of Overdue Payments` | Decimal |  | Geciken ödemelerin toplam tutarı | 22 |
| `Pct Overdue Due to Dispute` | Decimal |  | Uyuşmazlık nedeniyle geciken oran (%) | 23 |
| `Mode Payment Time` | Integer |  | En sık görülen ödeme süresi | 24 |
| `Mode Payment Time Min.` | Integer |  | En sık görülen ödeme süresi (en az) | 25 |
| `Mode Payment Time Max.` | Integer |  | En sık görülen ödeme süresi (en çok) | 26 |
| `Median Payment Time` | Decimal |  | Ortanca ödeme süresi | 27 |
| `80th Percentile Payment Time` | Integer |  | Ödemelerin %80'inin tamamlandığı süre | 28 |
| `95th Percentile Payment Time` | Integer |  | Ödemelerin %95'inin tamamlandığı süre | 29 |
| `Pct Peppol Enabled` | Decimal |  | Peppol kullanan satıcı oranı (%) | 30 |
| `Pct Small Business Payments` | Decimal |  | Küçük işletmelere ödeme oranı (%) | 31 |

## Payment Practice Line

Ödeme uygulamaları raporu satırları

> Tablo numarası 688. SQL adı: `[ŞİRKET ADI$Payment Practice Line$64977288-facd-4b48-aaaa-bb0e288edfb3]` (Payment Practices uygulaması).

**Birincil anahtar:** `Header No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Header No.` | Integer |  | Başlık numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Aggregation Type` | Enum |  | Gruplama (1 Dönem, 2 Şirket büyüklüğü) | 3 |
| `Source Type` | Enum |  | Kaynak türü (1 Satıcı, 2 Müşteri, 3 Satıcı ve müşteri) | 4 |
| `Company Size Code` | Code | 20 | Şirket büyüklüğü kodu | 5 |
| `Payment Period Code` | Code | 20 | Ödeme dönemi kodu | 6 |
| `Average Agreed Payment Period` | Integer |  | Kararlaştırılan ortalama ödeme süresi | 7 |
| `Average Actual Payment Period` | Integer |  | Gerçekleşen ortalama ödeme süresi | 8 |
| `Pct Paid on Time` | Decimal |  | Zamanında ödenen oran (%) | 9 |
| `Pct Paid in Period` | Decimal |  | Dönemde ödenen fatura oranı (%) | 10 |
| `Pct Paid in Period (Amount)` | Decimal |  | Dönemde ödenen tutar oranı (%) | 11 |
| `Payment Period Description` | Text | 250 | Ödeme dönemi açıklaması | 12 |
| `Modified Manually` | Boolean |  | Elle değiştirildi | 13 |
| `Invoice Count` | Integer |  | Fatura sayısı | 15 |
| `Invoice Value` | Decimal |  | Fatura tutarı | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Header No.` | [`Payment Practice Header`](#payment-practice-header) | No. ile eşleşir |

## Payment Practice Data

Ödeme uygulamaları raporunun fatura bazında verisi

> Tablo numarası 686. SQL adı: `[ŞİRKET ADI$Payment Practice Data$64977288-facd-4b48-aaaa-bb0e288edfb3]` (Payment Practices uygulaması).

**Birincil anahtar:** `Header No.`, `Invoice Entry No.`, `Source Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Header No.` | Integer |  | Başlık numarası | 1 |
| `Invoice Entry No.` | Integer |  | Fatura hareketi numarası | 2 |
| `Source Type` | Enum |  | Kaynak türü (1 Satıcı, 2 Müşteri, 3 Satıcı ve müşteri) | 3 |
| `Pmt. Entry No.` | Integer |  | Ödeme hareketi numarası | 4 |
| `Invoice Posting Date` | Date |  | Faturanın kayıt tarihi | 5 |
| `Invoice Received Date` | Date |  | Faturanın alındığı tarih | 6 |
| `Due Date` | Date |  | Vade tarihi | 7 |
| `Pmt. Posting Date` | Date |  | Ödemenin kayıt tarihi | 8 |
| `Invoice Is Open` | Boolean |  | Fatura açık | 9 |
| `Invoice Doc. No.` | Code | 20 | Fatura belge numarası | 10 |
| `CV No.` | Code | 20 | Müşteri veya satıcı numarası | 11 |
| `Inv. External Document No.` | Code | 35 | Faturanın dış belge numarası | 12 |
| `Company Size Code` | Code | 20 | Şirket büyüklüğü kodu | 13 |
| `Agreed Payment Days` | Integer |  | Kararlaştırılan ödeme günü | 14 |
| `Actual Payment Days` | Integer |  | Gerçekleşen ödeme günü | 15 |
| `Invoice Amount` | Decimal |  | Fatura tutarı | 16 |
| `Dispute Status` | Code | 10 | Uyuşmazlık durumu | 20 |
| `Overdue Due to Dispute` | Boolean |  | Uyuşmazlık nedeniyle gecikti | 21 |
| `SCF Payment Date` | Date |  | Tedarik zinciri finansmanı ödeme tarihi | 22 |

## Payment Period

Ödeme süresi aralıkları (0-30, 31-60 gün)

> Tablo numarası 685. SQL adı: `[ŞİRKET ADI$Payment Period$64977288-facd-4b48-aaaa-bb0e288edfb3]` (Payment Practices uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Days From` | Integer |  | Başlangıç günü | 2 |
| `Days To` | Integer |  | Bitiş günü | 3 |
| `Description` | Text | 250 | Açıklama | 4 |

## Automatic Account Header

Otomatik hesap dağıtımı grupları

> Tablo numarası 4850. SQL adı: `[ŞİRKET ADI$Automatic Account Header$639580c8-7356-11ed-a1eb-0242ac120002]` (Automatic Account Codes uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 10 | Numara | 1 |
| `Description` | Text | 50 | Açıklama | 2 |
| `Balance` | Decimal |  | Bakiye; FlowField, SQL'de yok, kaynağı Automatic Account Line | 3 |

## Automatic Account Line

Otomatik hesap dağıtımı satırları

> Tablo numarası 4851. SQL adı: `[ŞİRKET ADI$Automatic Account Line$639580c8-7356-11ed-a1eb-0242ac120002]` (Automatic Account Codes uygulaması).

**Birincil anahtar:** `Automatic Acc. No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Automatic Acc. No.` | Code | 10 | Otomatik hesap grubu numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 3 |
| `Allocation %` | Decimal |  | Dağıtım oranı (%) | 4 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 5 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 6 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı G/L Account | 7 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Automatic Acc. No.` | [`Automatic Account Header`](#automatic-account-header) | No. ile eşleşir |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Digital Voucher Setup

Belge ekleme zorunluluğu açık mı (tek satır)

> Tablo numarası 5581. SQL adı: `[ŞİRKET ADI$Digital Voucher Setup$e2ae191d-8829-44c3-a373-3749a2742d4e]` (Enforced Digital Vouchers uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Boolean |  | Birincil anahtar (tabloda tek satır vardır) | 1 |
| `Enabled` | Boolean |  | Etkin | 2 |

## Digital Voucher Entry Setup

Kayıt türüne göre belge ekleme zorunluluğu

> Tablo numarası 5579. SQL adı: `[ŞİRKET ADI$Digital Voucher Entry Setup$e2ae191d-8829-44c3-a373-3749a2742d4e]` (Enforced Digital Vouchers uygulaması).

**Birincil anahtar:** `Entry Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry Type` | Enum |  | Hareket türü (0 boş, 1 Satış belgesi, 2 Satınalma belgesi, 3 Genel günlük, 4 Satış günlüğü, 5 Satınalma günlüğü) | 1 |
| `Check Type` | Enum |  | Denetim türü (0 Denetim yok, 1 Ek, 2 Ek veya not, 3 E-belge) | 2 |
| `Generate Automatically` | Boolean |  | Belgeyi kendiliğinden oluştur | 3 |
| `Skip If Manually Added` | Boolean |  | Elle eklenmişse atla | 4 |
| `Consider Blank Doc. Type` | Boolean |  | Belge türü boş kayıtları da denetle | 5 |

## Voucher Entry Source Code

Belge zorunluluğunun uygulandığı kaynak kodları

> Tablo numarası 5580. SQL adı: `[ŞİRKET ADI$Voucher Entry Source Code$e2ae191d-8829-44c3-a373-3749a2742d4e]` (Enforced Digital Vouchers uygulaması).

**Birincil anahtar:** `Entry Type`, `Source Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry Type` | Enum |  | Hareket türü (0 boş, 1 Satış belgesi, 2 Satınalma belgesi, 3 Genel günlük, 4 Satış günlüğü, 5 Satınalma günlüğü) | 1 |
| `Source Code` | Code | 10 | Kaynak kodu | 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |

## G/L Entry Review Log

İncelenen muhasebe kayıtlarının günlüğü

> Tablo numarası 22218. SQL adı: `[ŞİRKET ADI$G_L Entry Review Log$87990153-0e35-4e5d-ba61-2e93077d1699]` (Review General Ledger Entries uygulaması).

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 1 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 2 |
| `Reviewed Identifier` | Integer |  | İnceleme numarası | 3 |
| `Reviewed By` | Code | 50 | İnceleyen kullanıcı | 4 |
| `Reviewed Amount` | Decimal |  | İncelenen tutar | 5 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 6 |
| `Reviewed At` | DateTime |  | İnceleme zamanı | 7 |

## G/L Entry Review Setup

Muhasebe kaydı inceleme ayarı (tek satır)

> Tablo numarası 22217. SQL adı: `[ŞİRKET ADI$G_L Entry Review Setup$87990153-0e35-4e5d-ba61-2e93077d1699]` (Review General Ledger Entries uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `GLEntryReviewer` | Enum |  | Kayıt incelemesini yapan uygulama | 2 |

## Excise Tax Type

Özel tüketim vergisi türleri

> Tablo numarası 7412. SQL adı: `[ŞİRKET ADI$Excise Tax Type$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Tax Basis` | Enum |  | Verginin hesaplandığı ölçü (0 Ağırlık, 1 Şeker içeriği, 2 Etkin madde, 3 Hacim, 4 Saf alkol, 5 Miktar) | 3 |
| `Enabled` | Boolean |  | Etkin | 4 |
| `Report Caption` | Text | 50 | Rapor adı | 5 |
| `Bonded Location Treatment` | Enum |  | Antrepo lokasyonunda uygulama (0 Yok say, 1 Askıya al) | 6 |

## Excise Tax Rate

Özel tüketim vergisi oranları

> Tablo numarası 7416. SQL adı: `[ŞİRKET ADI$Excise Tax Rate$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes uygulaması).

**Birincil anahtar:** `Excise Tax Type Code`, `Source Type`, `Source No.`, `Item Category Code`, `Effective From Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Excise Tax Type Code` | Code | 20 | Özel tüketim vergisi türü kodu | 1 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Stok, 2 Duran varlık) | 2 |
| `Source No.` | Code | 20 | Kaynak numarası | 3 |
| `Excise Duty` | Decimal |  | Birim başına vergi tutarı | 4 |
| `Effective From Date` | Date |  | Yürürlük tarihi | 5 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Excise Calculation Type` | Enum |  | Hesaplama yöntemi (0 Maktu (birim başına), 1 Nispi, 2 Karma) | 8 |
| `Excise Duty %` | Decimal |  | Vergi oranı (%) | 9 |
| `Item Category Code` | Code | 20 | Stok kategorisi kodu | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Excise Tax Type Code` | [`Excise Tax Type`](#excise-tax-type) | Code ile eşleşir |
| `Source No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Source Type = Item iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Asset iken |
| `Item Category Code` | [`Item Category`](08-stok.md#item-category) | Code ile eşleşir |

## Excise Tax Item/FA Rate

Stok ve duran varlığa göre özel tüketim vergisi oranları

> Tablo numarası 7413. SQL adı: `[ŞİRKET ADI$Excise Tax Item_FA Rate$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes uygulaması).

**Birincil anahtar:** `Excise Tax Type Code`, `Source Type`, `Source No.`, `Effective From Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Excise Tax Type Code` | Code | 20 | Özel tüketim vergisi türü kodu | 1 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Stok, 2 Duran varlık) | 2 |
| `Source No.` | Code | 20 | Kaynak numarası | 3 |
| `Excise Duty` | Decimal |  | Birim başına vergi tutarı | 4 |
| `Effective From Date` | Date |  | Yürürlük tarihi | 5 |
| `Description` | Text | 100 | Açıklama | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Excise Tax Type Code` | [`Excise Tax Type`](#excise-tax-type) | Code ile eşleşir |
| `Source No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Source Type = Item iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Asset iken |

## Item Excise Tax

Stokun özel tüketim vergisi türleri

> Tablo numarası 7415. SQL adı: `[ŞİRKET ADI$Item Excise Tax$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes uygulaması).

**Birincil anahtar:** `Item No.`, `Excise Tax Type Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Excise Tax Type Code` | Code | 20 | Özel tüketim vergisi türü kodu | 2 |
| `Quantity for Excise Tax` | Decimal |  | Vergiye esas miktar | 3 |
| `Excise Unit of Measure Code` | Code | 10 | Vergiye esas ölçü birimi | 4 |
| `Excise Tax Type Description` | Text | 100 | Vergi türünün açıklaması | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Excise Tax Type Code` | [`Excise Tax Type`](#excise-tax-type) | Code ile eşleşir |
| `Excise Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Excise Tax Entry Permission

Vergi türünün uygulanacağı stok hareketleri

> Tablo numarası 7414. SQL adı: `[ŞİRKET ADI$Excise Tax Entry Permission$a7bd3b4e-5469-4185-88b5-06745dd4c153]` (Excise Taxes uygulaması).

**Birincil anahtar:** `Excise Tax Type Code`, `Excise Entry Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Excise Tax Type Code` | Code | 20 | Özel tüketim vergisi türü kodu | 1 |
| `Excise Entry Type` | Enum |  | Vergi doğuran stok hareketi türü (0 boş, 1 Alış, 2 Satış, 3 Artı düzeltme, 4 Eksi düzeltme, 5 Çıktı, 6 Montaj çıktısı, 7 Transfer sevkiyatı, 8 Transfer girişi, 9 Sarf) | 2 |
| `Allowed` | Boolean |  | İzinli | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Excise Tax Type Code` | [`Excise Tax Type`](#excise-tax-type) | Code ile eşleşir |

## VAT Group Calculation

KDV grubu üyelerinin tutarları

> Tablo numarası 4701. SQL adı: `[ŞİRKET ADI$VAT Group Calculation$c50a4bf0-db51-4ad2-88d5-fe2287da0eb8]` (VAT Group Management uygulaması).

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `VAT Group Submission No.` | Code | 20 | KDV grubu gönderim numarası | 2 |
| `VAT Group Submission ID` | Guid |  | KDV grubu gönderim kimliği | 3 |
| `VAT Report No.` | Code | 20 | KDV raporu numarası | 4 |
| `Group Member Name` | Text | 250 | Grup üyesinin adı | 5 |
| `Box No.` | Text | 30 | Beyan kutusu numarası | 6 |
| `Amount` | Decimal |  | Tutar | 7 |
| `Submitted On` | DateTime |  | Gönderilme zamanı | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](17-kdv-vergi.md#vat-report-header) | No. ile eşleşir |

## Data Archive

Veri arşivleri (silinmeden önce saklanan kayıtlar)

> Tablo numarası 600. SQL adı: `[ŞİRKET ADI$Data Archive$7819d79d-feea-4f09-bbed-5bbaca4bf323]` (Data Archive uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Description` | Text | 80 | Açıklama | 6 |
| `No. of Tables` | Integer |  | Tablo sayısı; FlowField, SQL'de yok, kaynağı Data Archive Table | 7 |
| `No. of Records` | Integer |  | Kayıt sayısı; FlowField, SQL'de yok, kaynağı Data Archive Table | 8 |
| `Created by User` | Text | 50 | Oluşturan kullanıcı; FlowField, SQL'de yok, kaynağı User | 9 |

## Data Archive Table

Arşivdeki tabloların JSON biçiminde verisi

> Tablo numarası 601. SQL adı: `[ŞİRKET ADI$Data Archive Table$7819d79d-feea-4f09-bbed-5bbaca4bf323]` (Data Archive uygulaması).

**Birincil anahtar:** `Data Archive Entry No.`, `Table No.`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Data Archive Entry No.` | Integer |  | Arşiv kayıt numarası | 1 |
| `Table No.` | Integer |  | Tablo numarası | 2 |
| `Entry No.` | Integer |  | Kayıt numarası | 3 |
| `Table Name` | Text | 80 | Tablo adı; FlowField, SQL'de yok, kaynağı Table Metadata | 4 |
| `Table Fields (json)` | Media |  | Tablonun alan listesi (JSON) | 5 |
| `Created On` | DateTime |  | Oluşturma zamanı | 6 |
| `Description` | Text | 80 | Açıklama | 7 |
| `Table Data (json)` | Media |  | Tablonun kayıtları (JSON) | 8 |
| `No. of Records` | Integer |  | Kayıt sayısı | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Archive Entry No.` | [`Data Archive`](#data-archive) | Entry No. ile eşleşir |

## Data Archive Media Field

Arşivdeki resim ve dosyalar

> Tablo numarası 602. SQL adı: `[ŞİRKET ADI$Data Archive Media Field$7819d79d-feea-4f09-bbed-5bbaca4bf323]` (Data Archive uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Data Archive Entry No.` | Integer |  | Arşiv kayıt numarası | 2 |
| `Table No.` | Integer |  | Tablo numarası | 3 |
| `Field Content` | Media |  | Medya içeriği | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Archive Entry No.` | [`Data Archive`](#data-archive) | Entry No. ile eşleşir |

## Master Data Management Setup

Şirketler arası kart eşitleme kurulumu (tek satır)

> Tablo numarası 7230. SQL adı: `[ŞİRKET ADI$Master Data Management Setup$a01864f8-9c3f-42f6-8328-8d7be1ce3e20]` (Master Data Management uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 20 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Is Enabled` | Boolean |  | Bağlantı açık | 60 |
| `Company Name` | Text | 30 | Şirket adı | 151 |
| `Delay Job Scheduling` | Boolean |  | Eşitleme işini geciktir | 152 |
| `Source Environment Name` | Text | 100 | Kaynak ortamın adı | 155 |
| `Source Environment URL` | Text | 250 | Kaynak ortamın adresi | 156 |
| `Source Company Name` | Text | 100 | Kaynak şirketin adı | 157 |
| `Source OAuth Client Id` | Text | 100 | Kaynak ortam için OAuth istemci kimliği | 158 |
| `Source Client Secret Key` | Guid |  | İstemci gizli bilgisinin saklama kimliği | 159 |
| `Source Client Certificate Key` | Guid |  | İstemci sertifikasının saklama kimliği | 160 |
| `Source Cert. Password Key` | Guid |  | Sertifika parolasının saklama kimliği | 161 |
| `Source Cert. Thumbprint` | Text | 50 | Sertifika parmak izi | 162 |
| `Source Cert. Expiration Date` | DateTime |  | Sertifikanın bitiş tarihi | 163 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Company Name` | [`Company`](30-platform.md#company) | Name ile eşleşir |

## Master Data Mgt. Coupling

Kaynak şirket ile bu şirketteki kaydın bağı

> Tablo numarası 7231. SQL adı: `[ŞİRKET ADI$Master Data Mgt_ Coupling$a01864f8-9c3f-42f6-8328-8d7be1ce3e20]` (Master Data Management uygulaması).

**Birincil anahtar:** `Integration System ID`, `Local System ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Integration System ID` | Guid |  | Kaynak şirketteki kaydın SystemId değeri | 2 |
| `Local System ID` | Guid |  | Bu şirketteki kaydın SystemId değeri | 3 |
| `Last Synch. Modified On` | DateTime |  | Eşitlenen son değişiklik zamanı | 4 |
| `Last Synch. Int. Modified On` | DateTime |  | Kaynakta eşitlenen son değişiklik zamanı | 5 |
| `Table ID` | Integer |  | Tablo numarası | 6 |
| `Last Synch. Result` | Option |  | Son eşitleme sonucu (0 boş, 1 Başarılı, 2 Başarısız) | 7 |
| `Last Synch. Int. Result` | Option |  | Kaynak yönündeki son eşitleme sonucu (0 boş, 1 Başarılı, 2 Başarısız) | 8 |
| `Last Synch. Job ID` | Guid |  | Son eşitleme işi numarası | 9 |
| `Last Synch. Int. Job ID` | Guid |  | Kaynak yönündeki son eşitleme işi | 10 |
| `Skipped` | Boolean |  | Eşitlemede atlanıyor | 11 |
| `Consecutive Failure Count` | Integer |  | Art arda hata sayısı | 12 |

## Master Data Mgt. Subscriber

Kart verisini alan şirketler

> Tablo numarası 7234. SQL adı: `[ŞİRKET ADI$Master Data Mgt_ Subscriber$a01864f8-9c3f-42f6-8328-8d7be1ce3e20]` (Master Data Management uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Integer |  | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Company Name` | Text | 30 | Şirket adı | 2 |

## Master Data Full Synch. R. Ln.

Kart verilerinin ilk tam eşitleme durumu

> Tablo numarası 7233. SQL adı: `[ŞİRKET ADI$Master Data Full Synch_ R_ Ln_$a01864f8-9c3f-42f6-8328-8d7be1ce3e20]` (Master Data Management uygulaması).

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 20 | Ad | 1 |
| `Dependency Filter` | Text | 250 | Bağlı eşlemeler süzgeci | 2 |
| `Session ID` | Integer |  | Oturum numarası | 3 |
| `To Int. Table Job ID` | Guid |  | Karşı tabloya eşitleme işi | 4 |
| `To Int. Table Job Status` | Option |  | Karşı tabloya eşitleme durumu (0 boş, 1 Başarılı, 2 İşlemde, 3 Hata) | 5 |
| `From Int. Table Job ID` | Guid |  | Karşı tablodan eşitleme işi | 6 |
| `From Int. Table Job Status` | Option |  | Karşı tablodan eşitleme durumu (0 boş, 1 Başarılı, 2 İşlemde, 3 Hata) | 7 |
| `Direction` | Option |  | Yön (0 Çift yönlü, 1 Dış tabloya, 2 Dış tablodan) | 8 |
| `Job Queue Entry ID` | Guid |  | İş kuyruğu kaydı | 9 |
| `Job Queue Entry Status` | Option |  | İş kuyruğu kaydının durumu (0 boş, 1 Hazır, 2 İşlemde, 3 Hata, 4 Beklemede, 5 Bitti, 6 Hareketsizlik nedeniyle beklemede, 7 Bekliyor) | 10 |
| `Initial Synch Recommendation` | Option |  | Önerilen ilk eşitleme yöntemi (0 Tam eşitleme, 1 Kayıtları eşle, 2 Kayıt yok) | 13 |

## Audit File Export Header

Denetim dosyası (SAF-T) oluşturma işleri

> Tablo numarası 5265. SQL adı: `[ŞİRKET ADI$Audit File Export Header$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `G/L Account Mapping Code` | Code | 20 | Ana hesap eşleme kodu | 2 |
| `Audit File Export Format` | Enum |  | Denetim dosyası biçimi | 3 |
| `Audit File Name` | Text | 1024 | Denetim dosyası adı | 4 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5 |
| `Ending Date` | Date |  | Bitiş tarihi | 6 |
| `Header Comment` | Text | 250 | Dosya başlığındaki açıklama | 10 |
| `Contact` | Text | 250 | İlgili kişi | 11 |
| `Split By Month` | Boolean |  | Aylara böl | 15 |
| `Split By Date` | Boolean |  | Günlere böl | 16 |
| `Archive to Zip` | Boolean |  | Zip olarak arşivle | 17 |
| `Create Multiple Zip Files` | Boolean |  | Birden çok zip oluştur | 18 |
| `Parallel Processing` | Boolean |  | Paralel çalıştır | 30 |
| `Max No. Of Jobs` | Integer |  | En çok paralel iş sayısı | 31 |
| `Earliest Start Date/Time` | DateTime |  | En erken başlama zamanı | 32 |
| `Status` | Option |  | Durum (0 Başlamadı, 1 Sürüyor, 2 Başarısız, 3 Tamamlandı) | 33 |
| `Execution Start Date/Time` | DateTime |  | Çalışmanın başlangıcı | 35 |
| `Execution End Date/Time` | DateTime |  | Çalışmanın bitişi | 36 |
| `Latest Data Check Date/Time` | DateTime |  | Son veri denetimi zamanı | 37 |
| `Data check status` | Enum |  | Veri denetiminin durumu (0 boş, 1 Başarısız, 2 Geçti) | 38 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Account Mapping Code` | [`G/L Account Mapping Header`](#gl-account-mapping-header) | Code ile eşleşir; Audit File Export Format = Audit File Export Format |

## Audit File Export Line

Denetim dosyasının bölümleri

> Tablo numarası 5266. SQL adı: `[ŞİRKET ADI$Audit File Export Line$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `ID`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Task ID` | Guid |  | Zamanlanmış görev kimliği | 3 |
| `Progress` | Integer |  | İlerleme | 4 |
| `Status` | Option |  | Durum (0 Başlamadı, 1 Sürüyor, 2 Başarısız, 3 Tamamlandı) | 5 |
| `Data Class` | Enum |  | Veri sınıfı (0 Yok, 1 Kart verileri, 2 Muhasebe kayıtları, 3 Kaynak belgeler, 4 Özel) | 6 |
| `Description` | Text | 250 | Açıklama | 7 |
| `No. Of Attempts` | Integer |  | Deneme sayısı | 8 |
| `Starting Date` | Date |  | Başlangıç tarihi | 10 |
| `Ending Date` | Date |  | Bitiş tarihi | 11 |
| `Audit File Name` | Text | 1024 | Denetim dosyası adı | 20 |
| `Audit File Content` | Blob |  | Üretilen dosya içeriği | 21 |
| `Server Instance ID` | Integer |  | Sunucu örneği numarası | 30 |
| `Session ID` | Integer |  | Oturum numarası | 31 |
| `Created Date/Time` | DateTime |  | Oluşturma zamanı | 32 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ID` | [`Audit File Export Header`](#audit-file-export-header) | ID ile eşleşir |

## Audit File

Oluşan denetim dosyaları

> Tablo numarası 5267. SQL adı: `[ŞİRKET ADI$Audit File$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `Export ID`, `File No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Export ID` | Integer |  | Dışa aktarma numarası | 1 |
| `File No.` | Integer |  | Dosya numarası | 2 |
| `File Name` | Text | 1024 | Dosya adı | 4 |
| `File Content` | Blob |  | Dosya içeriği | 5 |
| `File Size` | Text | 20 | Dosya boyutu | 6 |

## Audit File Export Setup

Denetim dosyası kurulumu (tek satır)

> Tablo numarası 5264. SQL adı: `[ŞİRKET ADI$Audit File Export Setup$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Integer |  | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Audit File Export Format` | Enum |  | Denetim dosyası biçimi | 2 |
| `Standard Account Type` | Enum |  | Standart hesap türü | 3 |
| `Last Tax Code` | Integer |  | Son kullanılan vergi kodu | 10 |
| `Default Post Code` | Code | 20 | Varsayılan posta kodu | 11 |
| `Check Company Information` | Boolean |  | Şirket bilgilerini denetle | 20 |
| `Check Customer` | Boolean |  | Müşterileri denetle | 21 |
| `Check Vendor` | Boolean |  | Satıcıları denetle | 22 |
| `Check Bank Account` | Boolean |  | Banka hesaplarını denetle | 23 |
| `Check Post Code` | Boolean |  | Posta kodlarını denetle | 24 |
| `Check Address` | Boolean |  | Adresleri denetle | 25 |

## Audit File Export Format Setup

Denetim dosyası biçimlerinin ayarları

> Tablo numarası 5268. SQL adı: `[ŞİRKET ADI$Audit File Export Format Setup$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `Audit File Export Format`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Audit File Export Format` | Enum |  | Denetim dosyası biçimi | 1 |
| `Audit File Name` | Text | 1024 | Denetim dosyası adı | 3 |
| `Archive to Zip` | Boolean |  | Zip olarak arşivle | 4 |

## Audit Export Data Type Setup

Denetim dosyasında aktarılacak veri türleri

> Tablo numarası 5269. SQL adı: `[ŞİRKET ADI$Audit Export Data Type Setup$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `Audit File Export Format`, `Export Data Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Audit File Export Format` | Enum |  | Denetim dosyası biçimi | 1 |
| `Export Data Type` | Enum |  | Aktarılacak veri türü | 2 |
| `Export Data Class` | Enum |  | Aktarılacak veri sınıfı (0 Yok, 1 Kart verileri, 2 Muhasebe kayıtları, 3 Kaynak belgeler, 4 Özel) | 3 |
| `Export Enabled` | Boolean |  | Aktarılsın | 4 |

## Standard Account

Resmî (standart) hesap planı hesapları

> Tablo numarası 5263. SQL adı: `[ŞİRKET ADI$Standard Account$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `Type`, `Category No.`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür | 1 |
| `Category No.` | Code | 20 | Kategori numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Description` | Text | 250 | Açıklama | 4 |
| `Extended No.` | Text | 500 | Uzatılmış numara | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Category No.` | [`Standard Account Category`](#standard-account-category) | No. ile eşleşir; Standard Account Type = Type |

## Standard Account Category

Standart hesap kategorileri

> Tablo numarası 5262. SQL adı: `[ŞİRKET ADI$Standard Account Category$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `Standard Account Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Standard Account Type` | Enum |  | Standart hesap türü | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Extended No.` | Text | 500 | Uzatılmış numara | 4 |

## G/L Account Mapping Header

Standart hesap planına eşleme başlıkları

> Tablo numarası 5260. SQL adı: `[ŞİRKET ADI$G_L Account Mapping Header$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Standard Account Type` | Enum |  | Standart hesap türü | 2 |
| `Audit File Export Format` | Enum |  | Denetim dosyası biçimi | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 10 |
| `Ending Date` | Date |  | Bitiş tarihi | 11 |
| `Period Type` | Enum |  | Dönem türü (0 Yok, 1 Muhasebe dönemi, 2 Tarih aralığı) | 12 |
| `Accounting Period` | Date |  | Muhasebe dönemi | 13 |
| `Include Incoming Balance` | Boolean |  | Devir bakiyesini dahil et | 14 |
| `Standard Account Category No.` | Code | 20 | Standart hesap kategorisi numarası | 15 |
| `Standard Account No.` | Code | 20 | Standart hesap numarası | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Accounting Period` | [`Accounting Period`](01-finans.md#accounting-period) | Starting Date ile eşleşir |
| `Standard Account Category No.` | [`Standard Account Category`](#standard-account-category) | No. ile eşleşir; Standard Account Type = Standard Account Type |
| `Standard Account No.` | [`Standard Account`](#standard-account) | No. ile eşleşir; Type = Standard Account Type; Category No. = Standard Account Category No. |

## G/L Account Mapping Line

Ana hesabın standart hesap karşılığı

> Tablo numarası 5261. SQL adı: `[ŞİRKET ADI$G_L Account Mapping Line$a41b0c3e-bf1c-4c97-ad1b-b430a3933ada]` (Audit File Export uygulaması).

**Birincil anahtar:** `G/L Account Mapping Code`, `G/L Account No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `G/L Account Mapping Code` | Code | 20 | Ana hesap eşleme kodu | 1 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 2 |
| `Standard Account Type` | Enum |  | Standart hesap türü | 3 |
| `Standard Account Category No.` | Code | 20 | Standart hesap kategorisi numarası | 4 |
| `Standard Account No.` | Code | 20 | Standart hesap numarası | 5 |
| `G/L Entries Exists` | Boolean |  | Muhasebe kaydı var | 6 |
| `G/L Account Name` | Text | 100 | Ana hesap adı; FlowField, SQL'de yok, kaynağı G/L Account | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Account Mapping Code` | [`G/L Account Mapping Header`](#gl-account-mapping-header) | Code ile eşleşir |
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Standard Account Category No.` | [`Standard Account Category`](#standard-account-category) | No. ile eşleşir; Standard Account Type = Standard Account Type |
| `Standard Account No.` | [`Standard Account`](#standard-account) | No. ile eşleşir; Type = Standard Account Type |

## Transaction Storage Setup

Kayıtları dış depoya aktarma ayarı (tek satır)

> Tablo numarası 6201. SQL adı: `[ŞİRKET ADI$Transaction Storage Setup$12fe63f9-1931-4404-be38-abfc46a2298d]` (Transactions and Receipts Storage uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Integer |  | Birincil anahtar (tabloda tek satır vardır) | 1 |
| `Earliest Start Time` | Time |  | En erken başlama saati | 2 |
| `Max. Number of Hours` | Integer |  | En çok çalışma süresi (saat) | 3 |

## Transact. Storage Task Entry

Dış depoya aktarma işleri

> Tablo numarası 6202. SQL adı: `[ŞİRKET ADI$Transact_ Storage Task Entry$12fe63f9-1931-4404-be38-abfc46a2298d]` (Transactions and Receipts Storage uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Task ID` | Guid |  | Zamanlanmış görev kimliği | 3 |
| `Status` | Enum |  | Durum (0 Yok, 1 Zamanlandı, 2 Başladı, 3 Tamamlandı, 4 Başarısız) | 4 |
| `Error Message` | Text | 1024 | Hata iletisi | 5 |
| `Error Call Stack` | Blob |  | Hata çağrı yığını | 6 |
| `Starting Date/Time` | DateTime |  | Başlangıç zamanı | 7 |
| `Ending Date/Time` | DateTime |  | Bitiş zamanı | 8 |
| `Is First Attempt` | Boolean |  | İlk deneme | 9 |
| `Scheduled Date/Time` | DateTime |  | Planlanan çalışma zamanı | 10 |

## Transact. Storage Table Entry

Dış depoya aktarmada tablo bazında durum

> Tablo numarası 6204. SQL adı: `[ŞİRKET ADI$Transact_ Storage Table Entry$12fe63f9-1931-4404-be38-abfc46a2298d]` (Transactions and Receipts Storage uygulaması).

**Birincil anahtar:** `Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Table Name` | Text | 80 | Tablo adı; FlowField, SQL'de yok, kaynağı Table Metadata | 2 |
| `Filter Record To DT` | DateTime |  | Kayıtların alınacağı son zaman | 4 |
| `Last Handled Date/Time` | DateTime |  | İşlenen son kaydın zamanı | 5 |
| `No. Of Records Exported` | Integer |  | Aktarılan kayıt sayısı | 6 |
| `Record Filters` | Text | 2048 | Kayıt süzgeçleri | 7 |
| `Exported To ABS` | Boolean |  | Azure depolamaya aktarıldı | 8 |
| `Blob Name in ABS` | Text | 2048 | Azure depolamadaki dosya adı | 9 |

## PowerBI Reports Setup

Hazır Power BI raporlarının kurulumu (tek satır)

> Tablo numarası 36951. SQL adı: `[ŞİRKET ADI$PowerBI Reports Setup$e4e86220-cac0-4ec3-b853-7c2fa610399d]` (Power BI Report embeddings for Dynamics 365 Business Central uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Code | 10 | Kayıt numarası | 1 |
| `First Month of Fiscal Calendar` | Integer |  | Mali takvimin ilk ayı | 2 |
| `First Day Of Week` | Option |  | Haftanın ilk günü (0 Pazar, 1 Pazartesi, 2 Salı, 3 Çarşamba, 4 Perşembe, 5 Cuma, 6 Cumartesi) | 3 |
| `ISO Country Holidays` | Option |  | Tatilleri alınacak ülke (0 AT, 1 AU, 2 BE, 3 CA, 4 DE, 5 ES, 6 FR, 7 GB, 8 IT, 9 NL, 10 NO, 11 PT, 12 SE, 13 US) | 4 |
| `Weekly Type` | Option |  | Haftalık mali takvim türü (0 Son, 1 En yakın) | 5 |
| `Quarter Week Type` | Option |  | Çeyreklerin hafta dağılımı | 6 |
| `Calendar Range` | Option |  | Takvim aralığı (0 Standart, 1 Mali takvim, 2 Haftalık) | 7 |
| `Calendar Gregorian Prefix` | Text | 10 | Takvim yılının ön eki | 8 |
| `Fiscal Gregorian Prefix` | Text | 10 | Mali yılın ön eki | 9 |
| `Fiscal Weekly Prefix` | Text | 10 | Haftalık mali yılın ön eki | 10 |
| `Use Custom Fiscal Periods` | Boolean |  | Özel mali dönemleri kullan | 12 |
| `Ignore Weekly Fiscal Periods` | Boolean |  | Haftalık mali dönemleri yok say | 13 |
| `Date Table Starting Date` | Date |  | Tarih tablosunun başlangıcı | 15 |
| `Date Table Ending Date` | Date |  | Tarih tablosunun bitişi | 16 |
| `Last Dim. Set Entry Date-Time` | DateTime |  | Boyut kümelerinin son güncellenme zamanı | 17 |
| `Time Zone` | Text | 180 | Saat dilimi | 18 |
| `Finance Start Date` | Date |  | Finans verisinin başlangıcı | 36952 |
| `Finance End Date` | Date |  | Finans verisinin bitişi | 36953 |
| `Cust. Ledger Entry Start Date` | Date |  | Müşteri hareketlerinin başlangıcı | 36954 |
| `Cust. Ledger Entry End Date` | Date |  | Müşteri hareketlerinin bitişi | 36955 |
| `Vend. Ledger Entry Start Date` | Date |  | Satıcı hareketlerinin başlangıcı | 36956 |
| `Vend. Ledger Entry End Date` | Date |  | Satıcı hareketlerinin bitişi | 36957 |
| `Finance Report Id` | Guid |  | Finans raporunun kimliği | 36950 |
| `Finance Report Name` | Text | 200 | Finans raporunun adı | 36951 |
| `Inventory Report Id` | Guid |  | Stok raporunun kimliği | 36980 |
| `Inventory Report Name` | Text | 200 | Stok raporunun adı | 36981 |
| `Inventory Val. Report Id` | Guid |  | Stok değerleme raporunun kimliği | 36990 |
| `Inventory Val. Report Name` | Text | 200 | Stok değerleme raporunun adı | 36991 |
| `Manufacturing Load Date Type` | Option |  | Üretim verisinin tarih seçimi (0 boş, 1 Başlangıç ve bitiş tarihi, 2 Göreli tarih) | 36958 |
| `Manufacturing Start Date` | Date |  | Üretim verisinin başlangıcı | 36959 |
| `Manufacturing End Date` | Date |  | Üretim verisinin bitişi | 36960 |
| `Manufacturing Date Formula` | DateFormula |  | Üretim verisinin tarih formülü | 36961 |
| `Manufacturing Report Id` | Guid |  | Üretim raporunun kimliği | 36978 |
| `Manufacturing Report Name` | Text | 200 | Üretim raporunun adı | 36979 |
| `Job Ledger Entry Start Date` | Date |  | Proje hareketlerinin başlangıcı | 36962 |
| `Job Ledger Entry End Date` | Date |  | Proje hareketlerinin bitişi | 36963 |
| `Projects Report Id` | Guid |  | Proje raporunun kimliği | 36976 |
| `Projects Report Name` | Text | 200 | Proje raporunun adı | 36977 |
| `Item Purch. Load Date Type` | Option |  | Alış verisinin tarih seçimi (0 boş, 1 Başlangıç ve bitiş tarihi, 2 Göreli tarih) | 36964 |
| `Item Purch. Start Date` | Date |  | Alış verisinin başlangıcı | 36965 |
| `Item Purch. End Date` | Date |  | Alış verisinin bitişi | 36966 |
| `Item Purch. Date Formula` | DateFormula |  | Alış verisinin tarih formülü | 36967 |
| `Purchases Report Id` | Guid |  | Satınalma raporunun kimliği | 36974 |
| `Purchases Report Name` | Text | 200 | Satınalma raporunun adı | 36975 |
| `Item Sales Load Date Type` | Option |  | Satış verisinin tarih seçimi (0 boş, 1 Başlangıç ve bitiş tarihi, 2 Göreli tarih) | 36968 |
| `Item Sales Start Date` | Date |  | Satış verisinin başlangıcı | 36969 |
| `Item Sales End Date` | Date |  | Satış verisinin bitişi | 36970 |
| `Item Sales Date Formula` | DateFormula |  | Satış verisinin tarih formülü | 36971 |
| `Sales Report Id` | Guid |  | Satış raporunun kimliği | 36972 |
| `Sales Report Name` | Text | 200 | Satış raporunun adı | 36973 |
| `Subs. Billing Report Name` | Text | 200 | Abonelik raporunun adı | 37000 |
| `Subscription Billing Report Id` | Guid |  | Abonelik raporunun kimliği | 37001 |
| `Sustainability Load Date Type` | Option |  | Sürdürülebilirlik verisinin tarih seçimi (0 boş, 1 Başlangıç ve bitiş tarihi, 2 Göreli tarih) | 37099 |
| `Sustainability Start Date` | Date |  | Sürdürülebilirlik verisinin başlangıcı | 37098 |
| `Sustainability End Date` | Date |  | Sürdürülebilirlik verisinin bitişi | 37097 |
| `Sustainability Date Formula` | DateFormula |  | Sürdürülebilirlik verisinin tarih formülü | 37096 |
| `Sustainability Report Id` | Guid |  | Sürdürülebilirlik raporunun kimliği | 37095 |
| `Sustainability Report Name` | Text | 200 | Sürdürülebilirlik raporunun adı | 37094 |

## PowerBI Flat Dim. Set Entry

Power BI için tek satıra açılmış boyut kümeleri

> Tablo numarası 36954. SQL adı: `[ŞİRKET ADI$PowerBI Flat Dim_ Set Entry$e4e86220-cac0-4ec3-b853-7c2fa610399d]` (Power BI Report embeddings for Dynamics 365 Business Central uygulaması).

**Birincil anahtar:** `Dimension Set ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 1 |
| `Value Count` | Integer |  | Dolu boyut sayısı | 2 |
| `Dimension 1 Value Code` | Code | 20 | 1. boyut değeri kodu | 3 |
| `Dimension 1 Value Name` | Text | 50 | 1. boyut değerinin adı | 4 |
| `Dimension 2 Value Code` | Code | 20 | 2. boyut değeri kodu | 5 |
| `Dimension 2 Value Name` | Text | 50 | 2. boyut değerinin adı | 6 |
| `Dimension 3 Value Code` | Code | 20 | 3. boyut değeri kodu | 7 |
| `Dimension 3 Value Name` | Text | 50 | 3. boyut değerinin adı | 8 |
| `Dimension 4 Value Code` | Code | 20 | 4. boyut değeri kodu | 9 |
| `Dimension 4 Value Name` | Text | 50 | 4. boyut değerinin adı | 10 |
| `Dimension 5 Value Code` | Code | 20 | 5. boyut değeri kodu | 11 |
| `Dimension 5 Value Name` | Text | 50 | 5. boyut değerinin adı | 12 |
| `Dimension 6 Value Code` | Code | 20 | 6. boyut değeri kodu | 13 |
| `Dimension 6 Value Name` | Text | 50 | 6. boyut değerinin adı | 14 |
| `Dimension 7 Value Code` | Code | 20 | 7. boyut değeri kodu | 15 |
| `Dimension 7 Value Name` | Text | 50 | 7. boyut değerinin adı | 16 |
| `Dimension 8 Value Code` | Code | 20 | 8. boyut değeri kodu | 17 |
| `Dimension 8 Value Name` | Text | 50 | 8. boyut değerinin adı | 18 |

## Account Category

Power BI raporunda ana hesap kategorisi eşlemesi

> Tablo numarası 36953. SQL adı: `[ŞİRKET ADI$Account Category$e4e86220-cac0-4ec3-b853-7c2fa610399d]` (Power BI Report embeddings for Dynamics 365 Business Central uygulaması).

**Birincil anahtar:** `Account Category Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Account Category Type` | Enum |  | Power BI hesap kategorisi türü | 1 |
| `G/L Acc. Category Entry No.` | Integer |  | Ana hesap kategorisinin kayıt numarası | 2 |
| `Parent Acc. Category Entry No.` | Integer |  | Üst hesap kategorisinin kayıt numarası | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Acc. Category Entry No.` | [`G/L Account Category`](01-finans.md#gl-account-category) | Entry No. ile eşleşir |
| `Parent Acc. Category Entry No.` | [`G/L Account Category`](01-finans.md#gl-account-category) | Entry No. ile eşleşir |

## Working Day

Power BI takviminde çalışma günleri

> Tablo numarası 36952. SQL adı: `[ŞİRKET ADI$Working Day$e4e86220-cac0-4ec3-b853-7c2fa610399d]` (Power BI Report embeddings for Dynamics 365 Business Central uygulaması).

**Birincil anahtar:** `Day Number`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Day Number` | Integer |  | Gün numarası | 1 |
| `Day Name` | Text | 50 | Gün adı | 2 |
| `Working` | Boolean |  | Çalışma günü | 3 |

## Data Search Setup (Table)

Veri aramasında aranan tablolar

> Tablo numarası 2681. SQL adı: `[ŞİRKET ADI$Data Search Setup (Table)$ac14293f-1eb7-4a7b-9936-b280da31970b]` (Data Search uygulaması).

**Birincil anahtar:** `Role Center ID`, `Table No.`, `Table Subtype`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table No.` | Integer |  | Tablo numarası | 1 |
| `Table Subtype` | Integer |  | Tablo alt türü | 2 |
| `Role Center ID` | Integer |  | Varsayılan rol merkezi numarası | 3 |
| `No. of Hits` | Integer |  | Aramada bulunma sayısı | 4 |
| `Table/Type ID` | Integer |  | Tablo ve tür kimliği | 5 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 9 |

## Data Search Setup (Field)

Veri aramasında aranan alanlar

> Tablo numarası 2682. SQL adı: `[ŞİRKET ADI$Data Search Setup (Field)$ac14293f-1eb7-4a7b-9936-b280da31970b]` (Data Search uygulaması).

**Birincil anahtar:** `Table No.`, `Field No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table No.` | Integer |  | Tablo numarası | 1 |
| `Field No.` | Integer |  | Alan numarası | 2 |
| `Field Caption` | Text | 100 | Alan adı; FlowField, SQL'de yok, kaynağı field | 3 |
| `Enable Search` | Boolean |  | Aramaya dahil | 4 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 9 |

## MS - Sales Forecast

Stok bazında satış tahminleri

> Tablo numarası 1850. SQL adı: `[ŞİRKET ADI$MS - Sales Forecast$c526b3e9-b8ca-4683-81ba-fcd5f6b1472a]` (Sales and Inventory Forecast uygulaması).

**Birincil anahtar:** `Item No.`, `Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Date` | Date |  | Tarih | 2 |
| `Quantity` | Decimal |  | Miktar | 3 |
| `Delta` | Decimal |  | Tahminin olası sapması | 4 |
| `Forecast Data` | Option |  | Tahmin türü (0 boş, 1 Sonuç) | 5 |
| `Variance %` | Decimal |  | Tahminin sapma yüzdesi | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |

## MS - Sales Forecast Parameter

Satış tahmininin hesaplandığı ayarlar

> Tablo numarası 1851. SQL adı: `[ŞİRKET ADI$MS - Sales Forecast Parameter$c526b3e9-b8ca-4683-81ba-fcd5f6b1472a]` (Sales and Inventory Forecast uygulaması).

**Birincil anahtar:** `Item No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item No.` | Code | 20 | Stok numarası | 1 |
| `Time Series Period Type` | Option |  | Tahmin dönemi türü (0 boş, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl) | 2 |
| `History Start Date` | Date |  | Geçmiş verinin başlangıcı | 3 |
| `Forecast Start Date` | Date |  | Tahminin başlangıcı | 4 |
| `Horizon` | Integer |  | Tahmin edilecek dönem sayısı | 5 |
| `Last Updated` | DateTime |  | Son güncelleme zamanı | 6 |

## MS - Sales Forecast Setup

Satış ve stok tahmini kurulumu (tek satır)

> Tablo numarası 1853. SQL adı: `[ŞİRKET ADI$MS - Sales Forecast Setup$c526b3e9-b8ca-4683-81ba-fcd5f6b1472a]` (Sales and Inventory Forecast uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Period Type` | Option |  | Dönem türü (0 boş, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl) | 2 |
| `Stockout Warning Horizon` | Integer |  | Stok yetersizliği uyarı süresi (dönem) | 4 |
| `Horizon` | Integer |  | Tahmin edilecek dönem sayısı | 5 |
| `API URI` | Text | 250 | Tahmin hizmetinin adresi | 6 |
| `API Key ID` | Guid |  | API anahtarının saklama kimliği | 7 |
| `Timeout (seconds)` | Integer |  | Zaman aşımı (saniye) | 8 |
| `Variance %` | Decimal |  | Kabul edilen en yüksek sapma (%) | 9 |
| `Expiration Period (Days)` | Integer |  | Tahminin geçerlilik süresi (gün) | 10 |
| `Historical Periods` | Integer |  | Geçmiş dönem sayısı | 11 |
| `Last Run Completed` | DateTime |  | Son çalışmanın bitişi | 12 |
| `Limit` | Decimal |  | Aylık işlem sınırı (saniye) | 13 |
| `Processing Time` | Decimal |  | İşleme saati | 14 |
| `Timeseries Model` | Option |  | Zaman serisi modeli (0 boş, 1 ETS, 2 STL, 3 ETS+ARIMA, 4 ETS+STL, 5 Hepsi, 6 TBATS) | 19 |
| `Enabled` | Boolean |  | Etkin | 20 |

## MS - PayPal Standard Account

PayPal ödeme bağlantısı hesapları

> Tablo numarası 1070. SQL adı: `[ŞİRKET ADI$MS - PayPal Standard Account$d09fa965-9a2a-424d-b704-69f3b54ed0ce]` (Payment Links to PayPal uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Integer |  | Birincil anahtar (tabloda tek satır vardır) | 1 |
| `Name` | Text | 250 | Ad | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Enabled` | Boolean |  | Etkin | 4 |
| `Always Include on Documents` | Boolean |  | Belgelere her zaman ekle | 5 |
| `Terms of Service` | Text | 250 | Hizmet koşulları bağlantısı | 8 |
| `Account ID` | Text | 250 | Hesap kimliği | 10 |
| `Target URL` | Blob |  | Ödeme sayfasının adresi | 12 |
| `Disable Webhook Notifications` | Boolean |  | Webhook bildirimlerini kapat | 20 |

## MS - PayPal Standard Template

PayPal ödeme bağlantısı şablonu

> Tablo numarası 1071. SQL adı: `[ŞİRKET ADI$MS - PayPal Standard Template$d09fa965-9a2a-424d-b704-69f3b54ed0ce]` (Payment Links to PayPal uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 250 | Ad | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Terms of Service` | Text | 250 | Hizmet koşulları bağlantısı | 8 |
| `Logo` | Blob |  | Logo | 11 |
| `Target URL` | Blob |  | Ödeme sayfasının adresi | 12 |
| `Logo URL` | Blob |  | Logonun adresi | 13 |
| `Logo Last Update DateTime` | DateTime |  | Logonun son güncellenme zamanı | 14 |
| `Logo Update Frequency` | Duration |  | Logo güncelleme sıklığı | 15 |

## MS - PayPal Transaction

PayPal'dan bildirilen ödemeler

> Tablo numarası 1077. SQL adı: `[ŞİRKET ADI$MS - PayPal Transaction$d09fa965-9a2a-424d-b704-69f3b54ed0ce]` (Payment Links to PayPal uygulaması).

**Birincil anahtar:** `Account ID`, `Transaction ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Account ID` | Code | 127 | Hesap kimliği | 1 |
| `Transaction ID` | Text | 19 | Banka işlem numarası | 2 |
| `Transaction Status` | Code | 10 | İşlem durumu | 3 |
| `Transaction Date` | DateTime |  | İşlem tarihi | 4 |
| `Transaction Type` | Code | 28 | PayPal işlem türü | 6 |
| `Currency Code` | Code | 3 | Para birimi kodu (boş: yerel para birimi) | 7 |
| `Gross Amount` | Decimal |  | Brüt tutar | 8 |
| `Net Amount` | Decimal |  | Net tutar | 9 |
| `Fee Amount` | Decimal |  | Kesilen ücret | 10 |
| `Payer E-mail` | Text | 127 | Ödeyenin e-postası | 11 |
| `Payer Name` | Text | 127 | Ödeyenin adı | 12 |
| `Payer Address` | Text | 100 | Ödeyenin adresi | 13 |
| `Note` | Text | 250 | Not | 14 |
| `Custom` | Text | 250 | Özel bilgi (belge bağlantısı) | 15 |
| `Invoice No.` | Code | 20 | Fatura numarası | 16 |
| `Response Date` | DateTime |  | Yanıt tarihi | 101 |
| `Details` | Blob |  | Ayrıntı | 200 |

## PEPPOL 3.0 Setup

PEPPOL 3.0 belge biçimi ayarı (tek satır)

> Tablo numarası 37202. SQL adı: `[ŞİRKET ADI$PEPPOL 3_0 Setup$e1966889-b5fb-4fda-a84c-ea71b590e1a9]` (PEPPOL uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `PEPPOL 3.0 Sales Format` | Enum |  | Satış belgesi biçimi (0 PEPPOL 3.0, satış, 1 PEPPOL 3.0, servis) | 2 |
| `PEPPOL 3.0 Service Format` | Enum |  | Servis belgesi biçimi (0 PEPPOL 3.0, satış, 1 PEPPOL 3.0, servis) | 3 |
| `PEPPOL 3.0 Purchase Format` | Enum |  | Satınalma belgesi biçimi | 4 |

## Email Logging Setup

E-postaları etkileşim olarak kaydetme ayarı (tek satır)

> Tablo numarası 1680. SQL adı: `[ŞİRKET ADI$Email Logging Setup$114e4e19-182b-42e2-b5a9-91d8b8ee8ce1]` (Email Logging Using Graph API uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Email Address` | Text | 250 | E-posta adresi | 2 |
| `Email Batch Size` | Integer |  | Bir seferde işlenecek e-posta sayısı | 3 |
| `Enabled` | Boolean |  | Etkin | 4 |
| `Client Id` | Text | 250 | Uygulama (istemci) kimliği | 5 |
| `Client Secret Key` | Guid |  | İstemci gizli bilgisinin saklama anahtarı | 6 |
| `Redirect URL` | Text | 2048 | Yönlendirme adresi | 7 |
| `Consent Given` | Boolean |  | Onay verildi | 8 |

## COHUB Enviroment

Company Hub'a bağlı ortamlar

> Tablo numarası 1152. SQL adı: `[COHUB Enviroment$c512d720-63b9-4b26-b062-a0c09b4ed322]` (Company Hub uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Privacy Blocked` | Boolean |  | Gizlilik nedeniyle bloke | 5 |
| `Link` | Text | 2048 | Ortamın bağlantı adresi | 6 |
| `Group Code` | Code | 20 | Grup kodu | 7 |
| `Address` | Text | 100 | Adres | 20 |
| `Address 2` | Text | 50 | Adresin devamı | 21 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 22 |
| `City` | Text | 30 | İl/ilçe | 23 |
| `County` | Text | 30 | Bölge/eyalet | 24 |
| `Post Code` | Code | 20 | Posta kodu | 25 |
| `Contact Name` | Text | 100 | İlgili kişi adı | 40 |
| `Contact Phone No.` | Text | 30 | İlgili kişinin telefonu | 41 |
| `Contact E-Mail` | Text | 80 | İlgili kişinin e-postası | 42 |
| `Home Page` | Text | 80 | Web sitesi | 103 |
| `Include Demo Companies` | Boolean |  | Tanıtım şirketlerini dahil et | 104 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Group Code` | [`COHUB Group`](#cohub-group) | Code ile eşleşir |

## COHUB Company Endpoint

Company Hub'daki şirketler

> Tablo numarası 1153. SQL adı: `[COHUB Company Endpoint$c512d720-63b9-4b26-b062-a0c09b4ed322]` (Company Hub uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Enviroment No.`, `Company Name`, `Assigned To`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Enviroment No.` | Code | 20 | Ortam numarası | 1 |
| `Company Name` | Text | 50 | Şirket adı | 3 |
| `ODATA Company URL` | Text | 250 | Şirketin OData adresi | 6 |
| `Company Display Name` | Text | 50 | Şirketin görünen adı | 9 |
| `Assigned To` | Guid |  | Atanan kullanıcı | 10 |
| `Evaulation Company` | Boolean |  | Tanıtım (deneme) şirketi | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Enviroment No.` | [`COHUB Enviroment`](#cohub-enviroment) | No. ile eşleşir |
| `Assigned To` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |

## COHUB Group

Company Hub şirket grupları

> Tablo numarası 1155. SQL adı: `[COHUB Group$c512d720-63b9-4b26-b062-a0c09b4ed322]` (Company Hub uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 50 | Açıklama | 2 |

## COHUB User Task

Company Hub'da toplanan kullanıcı görevleri

> Tablo numarası 1154. SQL adı: `[COHUB User Task$c512d720-63b9-4b26-b062-a0c09b4ed322]` (Company Hub uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Enviroment No.`, `Company Name`, `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Enviroment No.` | Code | 20 | Ortam numarası | 2 |
| `Company Name` | Text | 50 | Şirket adı | 3 |
| `Assigned To` | Guid |  | Atanan kullanıcı | 4 |
| `Created By` | Code | 50 | Oluşturan kullanıcı | 5 |
| `Created Date` | Date |  | Oluşturma tarihi | 6 |
| `Due Date` | Date |  | Vade tarihi | 7 |
| `Percent Complete` | Integer |  | Tamamlanma yüzdesi | 8 |
| `Start Date` | Date |  | Başlangıç tarihi | 9 |
| `Priority` | Option |  | Öncelik (0 boş, 1 Düşük, 2 Normal, 3 Yüksek) | 10 |
| `Title` | Text | 250 | Görevin başlığı | 11 |
| `Last Refreshed` | DateTime |  | Son yenilenme zamanı | 12 |
| `Company Display Name` | Text | 50 | Şirketin görünen adı | 13 |
| `Link` | Text | 250 | Ortamın bağlantı adresi | 14 |
| `User Task Group Assigned To` | Code | 20 | Atanan görev grubu | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Enviroment No.` | [`COHUB Enviroment`](#cohub-enviroment) | No. ile eşleşir |
| `Assigned To` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
