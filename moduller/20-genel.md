# Genel Tanımlar ve Kurulum Modülü

[← Ana sayfa](../README.md) · 35 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Company Information`](#company-information) | Şirket bilgileri (tek satır) | 62 |
| [`Country/Region`](#countryregion) | Ülkeler ve bölgeler | 11 |
| [`Post Code`](#post-code) | Posta kodları ve il/ilçe | 6 |
| [`Territory`](#territory) | Satış bölgeleri | 2 |
| [`Area`](#area) | Alanlar (Intrastat) | 2 |
| [`Transaction Type`](#transaction-type) | İşlem türleri (Intrastat) | 2 |
| [`Transaction Specification`](#transaction-specification) | İşlem ayrıntıları (Intrastat) | 2 |
| [`Transport Method`](#transport-method) | Taşıma yöntemleri (Intrastat) | 2 |
| [`Entry/Exit Point`](#entryexit-point) | Giriş ve çıkış noktaları (Intrastat) | 2 |
| [`Language`](#language) | Diller | 4 |
| [`No. Series`](#no-series) | Numara serileri | 5 |
| [`No. Series Line`](#no-series-line) | Numara serilerinin aralıkları ve son kullanılan numara | 14 |
| [`No. Series Relationship`](#no-series-relationship) | Birbirinin yerine seçilebilen numara serileri | 4 |
| [`Source Code`](#source-code) | Kaynak kodları: kaydın hangi işlemden geldiği | 2 |
| [`Source Code Setup`](#source-code-setup) | İşlemlere göre kaynak kodu ayarları (tek satır) | 53 |
| [`Reason Code`](#reason-code) | Neden kodları | 4 |
| [`Return Reason`](#return-reason) | İade nedenleri | 4 |
| [`Standard Text`](#standard-text) | Belge satırlarında kullanılan standart metinler | 2 |
| [`Extended Text Header`](#extended-text-header) | Ek metin başlıkları (stok, hesap, kaynak için) | 31 |
| [`Extended Text Line`](#extended-text-line) | Ek metin satırları | 6 |
| [`Comment Line`](#comment-line) | Kartların yorumları (müşteri, satıcı, stok, hesap) | 6 |
| [`Shipment Method`](#shipment-method) | Teslim şekilleri | 3 |
| [`Shipment Method Translation`](#shipment-method-translation) | Teslim şekli açıklamalarının çevirileri | 3 |
| [`Shipping Agent`](#shipping-agent) | Nakliyeciler | 4 |
| [`Shipping Agent Services`](#shipping-agent-services) | Nakliyecilerin hizmetleri ve süreleri | 5 |
| [`Base Calendar`](#base-calendar) | Temel takvimler | 3 |
| [`Base Calendar Change`](#base-calendar-change) | Temel takvimin çalışılmayan günleri | 6 |
| [`Customized Calendar Change`](#customized-calendar-change) | Müşteri, satıcı ve lokasyona özel takvim değişiklikleri | 10 |
| [`Rounding Method`](#rounding-method) | Yuvarlama yöntemleri | 6 |
| [`Report Selections`](#report-selections) | Belge türüne göre kullanılacak raporlar | 13 |
| [`Custom Report Selection`](#custom-report-selection) | Müşteri ve satıcıya özel rapor seçimleri | 16 |
| [`Document Sending Profile`](#document-sending-profile) | Belge gönderme profilleri (yazıcı, e-posta, elektronik belge) | 16 |
| [`Electronic Document Format`](#electronic-document-format) | Elektronik belge biçimleri | 7 |
| [`Certificate of Supply`](#certificate-of-supply) | AB teslim belgeleri | 12 |
| [`Printer Selection`](#printer-selection) | Kullanıcı ve rapora göre yazıcı seçimi | 4 |

## Company Information

Şirket bilgileri (tek satır)

> Tablo numarası 79. SQL adı: Business Central'da `[ŞİRKET ADI$Company Information$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Company Information]`.

> Base Application uygulamasının eklediği alanlar: `Use Reg. No. in E-Document`. SQL'de sütun adının sonuna `$437dbf0e-84ff-417a-965d-ed2bb9650972` eklenir.

> Tablodaki 64 alandan öne çıkan 62 alan listelenir.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Name 2` | Text | 50 | Adın devamı | 3 |
| `Address` | Text | 100 | Adres | 4 |
| `Address 2` | Text | 50 | Adresin devamı | 5 |
| `City` | Text | 30 | İl/ilçe | 6 |
| `Phone No.` | Text | 30 | Telefon | 7 |
| `Phone No. 2` | Text | 30 | İkinci telefon | 8 |
| `Telex No.` | Text | 30 | Teleks | 9 |
| `Fax No.` | Text | 30 | Faks | 10 |
| `Giro No.` | Text | 20 | Giro numarası | 11 |
| `Bank Name` | Text | 100 | Banka adı | 12 |
| `Bank Branch No.` | Text | 20 | Banka şube kodu | 13 |
| `Bank Account No.` | Text | 30 | Banka hesap numarası | 14 |
| `Payment Routing No.` | Text | 20 | Ödeme yönlendirme numarası | 15 |
| `Customs Permit No.` | Text | 10 | Gümrük izni numarası | 17 |
| `Customs Permit Date` | Date |  | Gümrük izni tarihi | 18 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 19 |
| `Registration No.` | Text | 20 | Sicil numarası | 20 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 21 |
| `Ship-to Name` | Text | 100 | Sevk adresi: ad | 22 |
| `Ship-to Name 2` | Text | 50 | Sevk adresi: adın devamı | 23 |
| `Ship-to Address` | Text | 100 | Sevk adresi: adres | 24 |
| `Ship-to Address 2` | Text | 50 | Sevk adresi: adresin devamı | 25 |
| `Ship-to City` | Text | 30 | Sevk adresi: il/ilçe | 26 |
| `Ship-to Contact` | Text | 100 | Sevk adresi: ilgili kişi | 27 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 28 |
| `Picture` | Blob |  | Resim | 29 |
| `Post Code` | Code | 20 | Posta kodu | 30 |
| `County` | Text | 30 | Bölge/eyalet | 31 |
| `Ship-to Post Code` | Code | 20 | Sevk adresi: posta kodu | 32 |
| `Ship-to County` | Text | 30 | Sevk adresi: bölge/eyalet | 33 |
| `E-Mail` | Text | 80 | E-posta | 34 |
| `Home Page` | Text | 255 | Web sitesi | 35 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 36 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 37 |
| `IBAN` | Code | 50 | IBAN | 38 |
| `SWIFT Code` | Code | 20 | SWIFT kodu | 39 |
| `Industrial Classification` | Text | 30 | Sanayi sınıflaması | 40 |
| `System Indicator` | Option |  | Sistem göstergesi (0 Yok, 1 Özel) | 46 |
| `Custom System Indicator Text` | Text | 250 | Sistem göstergesinin özel metni | 47 |
| `System Indicator Style` | Option |  | Sistem göstergesinin rengi | 48 |
| `Allow Blank Payment Info.` | Boolean |  | Boş ödeme bilgisine izin ver | 50 |
| `Contact Person` | Text | 50 | İlgili kişi | 51 |
| `Ship-to Phone No.` | Text | 30 | Sevk adresi: telefon | 52 |
| `GLN` | Code | 13 | Küresel konum numarası (GLN) | 90 |
| `EORI Number` | Text | 40 | EORI (gümrük) numarası | 92 |
| `Use GLN in Electronic Document` | Boolean |  | Elektronik belgede GLN kullan | 95 |
| `Picture - Last Mod. Date Time` | DateTime |  | Logonun son değişiklik zamanı | 96 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 98 |
| `Created DateTime` | DateTime |  | Oluşturma zamanı | 99 |
| `Demo Company` | Boolean |  | Tanıtım (demo) şirketi | 100 |
| `Alternative Language Code` | Code | 10 | Alternatif dil kodu | 200 |
| `Default Language Code` | Code | 10 | Varsayılan dil | 201 |
| `Brand Color Value` | Code | 10 | Marka rengi değeri | 300 |
| `Brand Color Code` | Code | 20 | Marka rengi kodu | 301 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Check-Avail. Period Calc.` | DateFormula |  | Kullanılabilirlik denetimi süresi | 5791 |
| `Check-Avail. Time Bucket` | Enum |  | Kullanılabilirlik denetimi zaman dilimi (0 Gün, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl, 5 Muhasebe dönemi) | 5792 |
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 7600 |
| `Cal. Convergence Time Frame` | DateFormula |  | Takvim yakınsama süresi | 7601 |
| `Use Reg. No. in E-Document` | Boolean |  | E-belgede sicil numarasını kullan | 6101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Ship-to City` | [`Post Code`](#post-code) | City ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Post Code` | [`Post Code`](#post-code) | Code ile eşleşir; Country/Region Code = '' iken |
| `Ship-to Post Code` | [`Post Code`](#post-code) | Code ile eşleşir; Ship-to Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](#countryregion) | Code ile eşleşir |
| `Ship-to Country/Region Code` | [`Country/Region`](#countryregion) | Code ile eşleşir |
| `SWIFT Code` | [`SWIFT Code`](04-banka-odeme.md#swift-code) | Code ile eşleşir |
| `Alternative Language Code` | [`Language`](#language) | Code ile eşleşir |
| `Default Language Code` | [`Language`](#language) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Base Calendar Code` | [`Base Calendar`](#base-calendar) | Code ile eşleşir |

## Country/Region

Ülkeler ve bölgeler

> Tablo numarası 9. SQL adı: Business Central'da `[ŞİRKET ADI$Country_Region$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Country_Region]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `ISO Code` | Code | 2 | ISO kodu | 4 |
| `ISO Numeric Code` | Code | 3 | ISO sayısal kodu | 5 |
| `EU Country/Region Code` | Code | 10 | AB ülke/bölge kodu | 6 |
| `Intrastat Code` | Code | 10 | Intrastat kodu | 7 |
| `Address Format` | Enum |  | Adres biçimi (0 Posta kodu ve il, 1 İl ve posta kodu, 2 İl, bölge ve posta kodu, 3 Boş satır, posta kodu ve il, 13 Özel) | 8 |
| `Contact Address Format` | Option |  | İlgili kişi adres biçimi (0 İlk, 1 Şirket adından sonra, 2 Son) | 9 |
| `VAT Scheme` | Code | 10 | KDV düzeni kodu | 10 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 11 |
| `County Name` | Text | 30 | Bölge/eyalet alanının adı | 12 |

## Post Code

Posta kodları ve il/ilçe

> Tablo numarası 225. SQL adı: Business Central'da `[ŞİRKET ADI$Post Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Post Code]`.

**Birincil anahtar:** `Code`, `City`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `City` | Text | 30 | İl/ilçe | 2 |
| `Search City` | Code | 30 | Aramada kullanılan il/ilçe | 3 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 4 |
| `County` | Text | 30 | Bölge/eyalet | 5 |
| `Time Zone` | Text | 180 | Saat dilimi | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](#countryregion) | Code ile eşleşir |

## Territory

Satış bölgeleri

> Tablo numarası 286. SQL adı: Business Central'da `[ŞİRKET ADI$Territory$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Territory]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |

## Area

Alanlar (Intrastat)

> Tablo numarası 284. SQL adı: Business Central'da `[ŞİRKET ADI$Area$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Area]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Text` | Text | 50 | Metin | 2 |

## Transaction Type

İşlem türleri (Intrastat)

> Tablo numarası 258. SQL adı: Business Central'da `[ŞİRKET ADI$Transaction Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transaction Type]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 80 | Açıklama | 2 |

## Transaction Specification

İşlem ayrıntıları (Intrastat)

> Tablo numarası 285. SQL adı: Business Central'da `[ŞİRKET ADI$Transaction Specification$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transaction Specification]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Text` | Text | 50 | Metin | 2 |

## Transport Method

Taşıma yöntemleri (Intrastat)

> Tablo numarası 259. SQL adı: Business Central'da `[ŞİRKET ADI$Transport Method$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transport Method]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Entry/Exit Point

Giriş ve çıkış noktaları (Intrastat)

> Tablo numarası 282. SQL adı: Business Central'da `[ŞİRKET ADI$Entry_Exit Point$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Entry_Exit Point]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Language

Diller

> Tablo numarası 8. SQL adı: `[ŞİRKET ADI$Language$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Windows Language ID` | Integer |  | Windows dil numarası (Türkçe 1055) | 6 |
| `Windows Language Name` | Text | 80 | Windows dil adı; FlowField, SQL'de yok, kaynağı Windows Language | 7 |

## No. Series

Numara serileri

> Tablo numarası 308. SQL adı: Business Central'da `[ŞİRKET ADI$No_ Series$f3552374-a1f2-4356-848e-196002525837]` (Business Foundation uygulaması), NAV'da (o sürümde varsa) `[ŞİRKET ADI$No_ Series]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Default Nos.` | Boolean |  | Numara kendiliğinden verilsin | 3 |
| `Manual Nos.` | Boolean |  | Elle numara girilebilir | 4 |
| `Date Order` | Boolean |  | Tarih sırası zorunlu | 5 |

## No. Series Line

Numara serilerinin aralıkları ve son kullanılan numara

> Tablo numarası 309. SQL adı: Business Central'da `[ŞİRKET ADI$No_ Series Line$f3552374-a1f2-4356-848e-196002525837]` (Business Foundation uygulaması), NAV'da (o sürümde varsa) `[ŞİRKET ADI$No_ Series Line]`.

> Sıra nesnesi kullanan serilerde son numara SQL SEQUENCE nesnesindedir, `Last No. Used` güncel olmayabilir.

**Birincil anahtar:** `Series Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Series Code` | Code | 20 | Seri kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Starting Date` | Date |  | Başlangıç tarihi | 3 |
| `Starting No.` | Code | 20 | İlk numara | 4 |
| `Ending No.` | Code | 20 | Son numara | 5 |
| `Warning No.` | Code | 20 | Uyarı numarası | 6 |
| `Increment-by No.` | Integer |  | Artış miktarı | 7 |
| `Last No. Used` | Code | 20 | Son kullanılan numara | 8 |
| `Open` | Boolean |  | Açık mı | 9 |
| `Last Date Used` | Date |  | Son kullanım tarihi | 10 |
| `Sequence Name` | Code | 40 | SQL sıra nesnesinin adı | 12 |
| `Starting Sequence No.` | BigInteger |  | Sıranın başlangıç değeri | 13 |
| `Implementation` | Enum |  | Kullanılan uygulama | 14 |
| `Temp Current Sequence No.` | BigInteger |  | Geçici güncel sıra numarası | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Series Code` | [`No. Series`](#no-series) | Code ile eşleşir |

## No. Series Relationship

Birbirinin yerine seçilebilen numara serileri

> Tablo numarası 310. SQL adı: Business Central'da `[ŞİRKET ADI$No_ Series Relationship$f3552374-a1f2-4356-848e-196002525837]` (Business Foundation uygulaması), NAV'da (o sürümde varsa) `[ŞİRKET ADI$No_ Series Relationship]`.

**Birincil anahtar:** `Code`, `Series Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Series Code` | Code | 20 | Seri kodu | 2 |
| `Description` | Text | 100 | Açıklama; FlowField, SQL'de yok, kaynağı No. Series | 3 |
| `Series Description` | Text | 100 | Seri açıklaması; FlowField, SQL'de yok, kaynağı No. Series | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`No. Series`](#no-series) | Code ile eşleşir |
| `Series Code` | [`No. Series`](#no-series) | Code ile eşleşir |

## Source Code

Kaynak kodları: kaydın hangi işlemden geldiği

> Tablo numarası 230. SQL adı: Business Central'da `[ŞİRKET ADI$Source Code$f3552374-a1f2-4356-848e-196002525837]` (Business Foundation uygulaması), NAV'da (o sürümde varsa) `[ŞİRKET ADI$Source Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Source Code Setup

İşlemlere göre kaynak kodu ayarları (tek satır)

> Tablo numarası 242. SQL adı: Business Central'da `[ŞİRKET ADI$Source Code Setup$f3552374-a1f2-4356-848e-196002525837]` (Business Foundation uygulaması), NAV'da (o sürümde varsa) `[ŞİRKET ADI$Source Code Setup]`.

> Base Application uygulamasının eklediği alanlar: `Primary Key` dışındaki alanların çoğu. SQL'de sütun adının sonuna `$437dbf0e-84ff-417a-965d-ed2bb9650972` eklenir.

> Tablodaki 83 alandan öne çıkan 53 alan listelenir.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Sales` | Code | 10 | Satış belgeleri | 2 |
| `Purchases` | Code | 10 | Satınalma belgeleri | 3 |
| `Inventory Post Cost` | Code | 10 | Stok maliyeti muhasebeleştirme | 4 |
| `Exchange Rate Adjmt.` | Code | 10 | Kur değerleme | 5 |
| `Post Recognition` | Code | 10 | Tanıma kaydı | 6 |
| `Post Value` | Code | 10 | Değer kaydı | 7 |
| `Close Income Statement` | Code | 10 | Gelir tablosu kapatma | 8 |
| `Consolidation` | Code | 10 | Konsolidasyon | 9 |
| `General Journal` | Code | 10 | Genel günlük | 10 |
| `Sales Journal` | Code | 10 | Satış günlüğü | 11 |
| `Purchase Journal` | Code | 10 | Alış günlüğü | 12 |
| `Cash Receipt Journal` | Code | 10 | Tahsilat günlüğü | 13 |
| `Payment Journal` | Code | 10 | Ödeme günlüğü | 14 |
| `Item Journal` | Code | 10 | Stok günlüğü | 16 |
| `Resource Journal` | Code | 10 | Kaynak günlüğü | 19 |
| `Job Journal` | Code | 10 | Proje günlüğü | 20 |
| `Sales Entry Application` | Code | 10 | Müşteri hareketi kapama | 21 |
| `Purchase Entry Application` | Code | 10 | Satıcı hareketi kapama | 22 |
| `VAT Settlement` | Code | 10 | KDV mahsubu | 23 |
| `Item Reclass. Journal` | Code | 10 | Stok yeniden sınıflama günlüğü | 33 |
| `Phys. Inventory Journal` | Code | 10 | Sayım günlüğü | 34 |
| `Financially Voided Check` | Code | 10 | Mali iptali yapılan çek | 37 |
| `Finance Charge Memo` | Code | 10 | Gecikme faizi belgesi | 38 |
| `Reminder` | Code | 10 | İhtar | 39 |
| `Deleted Document` | Code | 10 | Silinen belge | 40 |
| `IC General Journal` | Code | 10 | Şirketler arası genel günlük | 43 |
| `Unapplied Sales Entry Appln.` | Code | 10 | Müşteri kapamasını geri alma | 45 |
| `Unapplied Purch. Entry Appln.` | Code | 10 | Satıcı kapamasını geri alma | 46 |
| `Reversal` | Code | 10 | Ters kayıt | 47 |
| `Payment Reconciliation Journal` | Code | 10 | Ödeme mutabakatı günlüğü | 49 |
| `Assembly` | Code | 10 | Montaj | 900 |
| `Consumption Journal` | Code | 10 | Sarf günlüğü | 5400 |
| `Output Journal` | Code | 10 | Çıktı günlüğü | 5402 |
| `Flushing` | Code | 10 | Otomatik sarf | 5403 |
| `Capacity Journal` | Code | 10 | Kapasite günlüğü | 5404 |
| `Production Journal` | Code | 10 | Üretim günlüğü | 5500 |
| `Production Order` | Code | 10 | Üretim emri | 5502 |
| `Fixed Asset Journal` | Code | 10 | Duran varlık günlüğü | 5600 |
| `Fixed Asset G/L Journal` | Code | 10 | Duran varlık muhasebe günlüğü | 5601 |
| `Insurance Journal` | Code | 10 | Sigorta günlüğü | 5602 |
| `Transfer` | Code | 10 | Transfer | 5700 |
| `Revaluation Journal` | Code | 10 | Yeniden değerleme günlüğü | 5800 |
| `Adjust Cost` | Code | 10 | Maliyet düzeltme | 5801 |
| `Invt. Receipt` | Code | 10 | Stok girişi | 5850 |
| `Invt. Shipment` | Code | 10 | Stok çıkışı | 5851 |
| `Phys. Invt. Orders` | Code | 10 | Sayım emirleri | 5875 |
| `Whse. Item Journal` | Code | 10 | Depo stok günlüğü | 7300 |
| `Whse. Phys. Invt. Journal` | Code | 10 | Depo sayım günlüğü | 7302 |
| `Whse. Put-away` | Code | 10 | Depo yerleştirme | 7304 |
| `Whse. Pick` | Code | 10 | Depo toplama | 7305 |
| `Whse. Movement` | Code | 10 | Depo taşıma | 7306 |
| `Service Management` | Code | 10 | Servis yönetimi | 5900 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sales` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Purchases` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Inventory Post Cost` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Exchange Rate Adjmt.` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Post Recognition` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Post Value` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Close Income Statement` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Consolidation` | [`Source Code`](#source-code) | Code ile eşleşir |
| `General Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Sales Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Purchase Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Cash Receipt Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Payment Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Item Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Resource Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Job Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Sales Entry Application` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Purchase Entry Application` | [`Source Code`](#source-code) | Code ile eşleşir |
| `VAT Settlement` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Item Reclass. Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Phys. Inventory Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Financially Voided Check` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Finance Charge Memo` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Reminder` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Deleted Document` | [`Source Code`](#source-code) | Code ile eşleşir |
| `IC General Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Unapplied Sales Entry Appln.` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Unapplied Purch. Entry Appln.` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Reversal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Payment Reconciliation Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Assembly` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Consumption Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Output Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Flushing` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Capacity Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Production Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Production Order` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Fixed Asset Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Fixed Asset G/L Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Insurance Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Transfer` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Revaluation Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Adjust Cost` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Invt. Receipt` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Invt. Shipment` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Phys. Invt. Orders` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Whse. Item Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Whse. Phys. Invt. Journal` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Whse. Put-away` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Whse. Pick` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Whse. Movement` | [`Source Code`](#source-code) | Code ile eşleşir |
| `Service Management` | [`Source Code`](#source-code) | Code ile eşleşir |

## Reason Code

Neden kodları

> Tablo numarası 231. SQL adı: Business Central'da `[ŞİRKET ADI$Reason Code$f3552374-a1f2-4356-848e-196002525837]` (Business Foundation uygulaması), NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reason Code]`.

> Base Application uygulamasının eklediği alanlar: `Date Filter`, `Contract Gain/Loss Amount`. SQL'de sütun adının sonuna `$437dbf0e-84ff-417a-965d-ed2bb9650972` eklenir.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5900 |
| `Contract Gain/Loss Amount` | Decimal |  | Sözleşme kâr/zarar tutarı; FlowField, SQL'de yok, kaynağı Contract Gain/Loss Entry | 5901 |

## Return Reason

İade nedenleri

> Tablo numarası 6635. SQL adı: Business Central'da `[ŞİRKET ADI$Return Reason$f3552374-a1f2-4356-848e-196002525837]` (Business Foundation uygulaması), NAV'da (o sürümde varsa) `[ŞİRKET ADI$Return Reason]`.

> Base Application uygulamasının eklediği alanlar: `Default Location Code`, `Inventory Value Zero`. SQL'de sütun adının sonuna `$437dbf0e-84ff-417a-965d-ed2bb9650972` eklenir.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Default Location Code` | Code | 10 | Varsayılan lokasyon kodu | 3 |
| `Inventory Value Zero` | Boolean |  | Stok değeri sıfır | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |

## Standard Text

Belge satırlarında kullanılan standart metinler

> Tablo numarası 7. SQL adı: Business Central'da `[ŞİRKET ADI$Standard Text$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard Text]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Extended Text Header

Ek metin başlıkları (stok, hesap, kaynak için)

> Tablo numarası 279. SQL adı: Business Central'da `[ŞİRKET ADI$Extended Text Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Extended Text Header]`.

**Birincil anahtar:** `Table Name`, `No.`, `Language Code`, `Text No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Enum |  | Tablo adı (0 Standart metin, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 KDV açıklama maddesi) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Language Code` | Code | 10 | Dil kodu | 3 |
| `Text No.` | Integer |  | Metin numarası | 4 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5 |
| `Ending Date` | Date |  | Bitiş tarihi | 6 |
| `All Language Codes` | Boolean |  | Bütün diller için | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Sales Quote` | Boolean |  | Satış teklifinde | 11 |
| `Sales Invoice` | Boolean |  | Satış faturasında | 12 |
| `Sales Order` | Boolean |  | Satış siparişinde | 13 |
| `Sales Credit Memo` | Boolean |  | Satış alacak dekontunda | 14 |
| `Purchase Quote` | Boolean |  | Satınalma teklifinde | 15 |
| `Purchase Invoice` | Boolean |  | Satınalma faturasında | 16 |
| `Purchase Order` | Boolean |  | Satınalma siparişinde | 17 |
| `Purchase Credit Memo` | Boolean |  | Satınalma alacak dekontunda | 18 |
| `Reminder` | Boolean |  | İhtarda | 19 |
| `Finance Charge Memo` | Boolean |  | Gecikme faizi belgesinde | 20 |
| `Sales Blanket Order` | Boolean |  | Çerçeve satış siparişinde | 21 |
| `Purchase Blanket Order` | Boolean |  | Çerçeve satınalma siparişinde | 22 |
| `Prepmt. Sales Invoice` | Boolean |  | Ön ödeme satış faturasında | 23 |
| `Prepmt. Sales Credit Memo` | Boolean |  | Ön ödeme satış alacak dekontunda | 24 |
| `Prepmt. Purchase Invoice` | Boolean |  | Ön ödeme satınalma faturasında | 25 |
| `Prepmt. Purchase Credit Memo` | Boolean |  | Ön ödeme satınalma alacak dekontunda | 26 |
| `Job` | Boolean |  | Projede | 167 |
| `Sales Return Order` | Boolean |  | Satış iade siparişinde | 6600 |
| `Purchase Return Order` | Boolean |  | Satınalma iade siparişinde | 6605 |
| `Service Order` | Boolean |  | Servis siparişi | 5900 |
| `Service Quote` | Boolean |  | Servis teklifinde | 5901 |
| `Service Invoice` | Boolean |  | Servis faturasında | 5902 |
| `Service Credit Memo` | Boolean |  | Servis alacak dekontunda | 5903 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Standard Text`](#standard-text) | Code ile eşleşir; Table Name = Standard Text iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Table Name = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Table Name = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Table Name = Resource iken |
| `No.` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir; Table Name = VAT Clause iken |
| `Language Code` | [`Language`](#language) | Code ile eşleşir |

## Extended Text Line

Ek metin satırları

> Tablo numarası 280. SQL adı: Business Central'da `[ŞİRKET ADI$Extended Text Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Extended Text Line]`.

**Birincil anahtar:** `Table Name`, `No.`, `Language Code`, `Text No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Enum |  | Tablo adı (0 Standart metin, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 KDV açıklama maddesi) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Language Code` | Code | 10 | Dil kodu | 3 |
| `Text No.` | Integer |  | Metin numarası | 4 |
| `Line No.` | Integer |  | Satır numarası | 5 |
| `Text` | Text | 100 | Metin | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Standard Text`](#standard-text) | Code ile eşleşir; Table Name = Standard Text iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Table Name = G/L Account iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Table Name = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Table Name = Resource iken |
| `No.` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir; Table Name = VAT Clause iken |
| `Language Code` | [`Language`](#language) | Code ile eşleşir |

## Comment Line

Kartların yorumları (müşteri, satıcı, stok, hesap)

> Tablo numarası 97. SQL adı: Business Central'da `[ŞİRKET ADI$Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Comment Line]`.

**Birincil anahtar:** `Table Name`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Enum |  | Tablo adı | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Table Name = G/L Account iken |
| `No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Table Name = Customer iken |
| `No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Table Name = Vendor iken |
| `No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Table Name = Item iken |
| `No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Table Name = Resource iken |
| `No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Table Name = Job iken |
| `No.` | [`Resource Group`](12-proje-kaynak.md#resource-group) | No. ile eşleşir; Table Name = Resource Group iken |
| `No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Table Name = Bank Account iken |
| `No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir; Table Name = Campaign iken |
| `No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Table Name = Fixed Asset iken |
| `No.` | [`Insurance`](13-duran-varlik.md#insurance) | No. ile eşleşir; Table Name = Insurance iken |
| `No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Table Name = IC Partner iken |

## Shipment Method

Teslim şekilleri

> Tablo numarası 10. SQL adı: Business Central'da `[ŞİRKET ADI$Shipment Method$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Shipment Method]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 8 |

## Shipment Method Translation

Teslim şekli açıklamalarının çevirileri

> Tablo numarası 463. SQL adı: Business Central'da `[ŞİRKET ADI$Shipment Method Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Shipment Method Translation]`.

**Birincil anahtar:** `Shipment Method`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shipment Method` | Code | 10 | Teslim şekli | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shipment Method` | [`Shipment Method`](#shipment-method) | Code ile eşleşir |
| `Language Code` | [`Language`](#language) | Code ile eşleşir |

## Shipping Agent

Nakliyeciler

> Tablo numarası 291. SQL adı: Business Central'da `[ŞİRKET ADI$Shipping Agent$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Shipping Agent]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Internet Address` | Text | 250 | Takip sayfasının web adresi | 3 |
| `Account No.` | Text | 30 | Hesap numarası | 4 |

## Shipping Agent Services

Nakliyecilerin hizmetleri ve süreleri

> Tablo numarası 5790. SQL adı: Business Central'da `[ŞİRKET ADI$Shipping Agent Services$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Shipping Agent Services]`.

**Birincil anahtar:** `Shipping Agent Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 4 |
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 7600 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Shipping Agent Code` | [`Shipping Agent`](#shipping-agent) | Code ile eşleşir |
| `Base Calendar Code` | [`Base Calendar`](#base-calendar) | Code ile eşleşir |

## Base Calendar

Temel takvimler

> Tablo numarası 7600. SQL adı: Business Central'da `[ŞİRKET ADI$Base Calendar$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Base Calendar]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 30 | Ad | 2 |
| `Customized Changes Exist` | Boolean |  | Özel takvim değişikliği var; FlowField, SQL'de yok, kaynağı Customized Calendar Change | 3 |

## Base Calendar Change

Temel takvimin çalışılmayan günleri

> Tablo numarası 7601. SQL adı: Business Central'da `[ŞİRKET ADI$Base Calendar Change$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Base Calendar Change]`.

**Birincil anahtar:** `Base Calendar Code`, `Recurring System`, `Date`, `Day`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 1 |
| `Recurring System` | Option |  | Yineleme düzeni (0 boş, 1 Yıllık yinelenen, 2 Haftalık yinelenen) | 2 |
| `Date` | Date |  | Tarih | 3 |
| `Day` | Option |  | Gün (0 boş, 1 Pazartesi, 2 Salı, 3 Çarşamba, 4 Perşembe, 5 Cuma, 6 Cumartesi, 7 Pazar) | 4 |
| `Description` | Text | 30 | Açıklama | 5 |
| `Nonworking` | Boolean |  | Çalışılmayan gün | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Base Calendar Code` | [`Base Calendar`](#base-calendar) | Code ile eşleşir |

## Customized Calendar Change

Müşteri, satıcı ve lokasyona özel takvim değişiklikleri

> Tablo numarası 7602. SQL adı: Business Central'da `[ŞİRKET ADI$Customized Calendar Change$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Customized Calendar Change]`.

**Birincil anahtar:** `Source Type`, `Source Code`, `Additional Source Code`, `Base Calendar Code`, `Recurring System`, `Date`, `Day`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Source Type` | Enum |  | Kaynak türü (0 Şirket, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Nakliyeci, 5 Servis) | 1 |
| `Source Code` | Code | 20 | Kaynak kodu | 2 |
| `Additional Source Code` | Code | 20 | Ek kaynak kodu | 3 |
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 4 |
| `Recurring System` | Option |  | Yineleme düzeni (0 boş, 1 Yıllık yinelenen, 2 Haftalık yinelenen) | 5 |
| `Date` | Date |  | Tarih | 6 |
| `Day` | Option |  | Gün (0 boş, 1 Pazartesi, 2 Salı, 3 Çarşamba, 4 Perşembe, 5 Cuma, 6 Cumartesi, 7 Pazar) | 7 |
| `Description` | Text | 30 | Açıklama | 8 |
| `Nonworking` | Boolean |  | Çalışılmayan gün | 9 |
| `Entry No.` | Integer |  | Kayıt numarası | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Base Calendar Code` | [`Base Calendar`](#base-calendar) | Code ile eşleşir |

## Rounding Method

Yuvarlama yöntemleri

> Tablo numarası 42. SQL adı: Business Central'da `[ŞİRKET ADI$Rounding Method$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Rounding Method]`.

**Birincil anahtar:** `Code`, `Minimum Amount`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Minimum Amount` | Decimal |  | En az tutar | 2 |
| `Amount Added Before` | Decimal |  | Yuvarlamadan önce eklenen tutar | 3 |
| `Type` | Option |  | Tür (0 En yakın, 1 Yukarı, 2 Aşağı) | 4 |
| `Precision` | Decimal |  | Hassasiyet | 5 |
| `Amount Added After` | Decimal |  | Yuvarlamadan sonra eklenen tutar | 6 |

## Report Selections

Belge türüne göre kullanılacak raporlar

> Tablo numarası 77. SQL adı: Business Central'da `[ŞİRKET ADI$Report Selections$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Report Selections]`.

> Tablodaki 18 alandan öne çıkan 13 alan listelenir.

**Birincil anahtar:** `Usage`, `Sequence`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Usage` | Enum |  | Kullanım yeri | 1 |
| `Sequence` | Code | 10 | Sıra | 2 |
| `Report ID` | Integer |  | Rapor numarası | 3 |
| `Report Caption` | Text | 250 | Rapor adı; FlowField, SQL'de yok, kaynağı Report Metadata | 4 |
| `Custom Report Layout Code` | Code | 20 | Özel rapor düzeni kodu | 7 |
| `Use for Email Attachment` | Boolean |  | E-posta eki olarak kullan | 19 |
| `Use for Email Body` | Boolean |  | E-posta gövdesi olarak kullan | 20 |
| `Email Body Layout Code` | Code | 20 | E-posta gövdesi düzeni kodu | 21 |
| `Email Body Layout Description` | Text | 250 | E-posta gövdesi düzeni açıklaması; FlowField, SQL'de yok, kaynağı Custom Report Layout | 22 |
| `Email Body Layout Type` | Enum |  | E-posta gövdesi düzeni türü | 25 |
| `Email Body Layout Name` | Text | 250 | E-posta gövdesi düzeni adı | 26 |
| `Report Layout Name` | Text | 250 | Rapor düzeni adı | 30 |
| `Report Layout Caption` | Text | 250 | Rapor düzeni başlığı; FlowField, SQL'de yok, kaynağı Report Layout List | 32 |

## Custom Report Selection

Müşteri ve satıcıya özel rapor seçimleri

> Tablo numarası 9657. SQL adı: Business Central'da `[ŞİRKET ADI$Custom Report Selection$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Custom Report Selection]`.

> Tablodaki 20 alandan öne çıkan 16 alan listelenir.

**Birincil anahtar:** `Source Type`, `Source No.`, `Usage`, `Sequence`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Source Type` | Integer |  | Kaynak türü | 1 |
| `Source No.` | Code | 20 | Kaynak numarası | 2 |
| `Usage` | Enum |  | Kullanım yeri | 3 |
| `Sequence` | Integer |  | Sıra | 4 |
| `Report ID` | Integer |  | Rapor numarası | 5 |
| `Report Caption` | Text | 250 | Rapor adı; FlowField, SQL'de yok, kaynağı Report Metadata | 6 |
| `Custom Report Layout Code` | Code | 20 | Özel rapor düzeni kodu | 7 |
| `Custom Report Description` | Text | 250 | Özel rapor açıklaması; FlowField, SQL'de yok, kaynağı Custom Report Layout | 8 |
| `Send To Email` | Text | 200 | Gönderilecek e-posta | 9 |
| `Use for Email Attachment` | Boolean |  | E-posta eki olarak kullan | 19 |
| `Use for Email Body` | Boolean |  | E-posta gövdesi olarak kullan | 20 |
| `Email Body Layout Code` | Code | 20 | E-posta gövdesi düzeni kodu | 21 |
| `Email Body Layout Description` | Text | 250 | E-posta gövdesi düzeni açıklaması; FlowField, SQL'de yok, kaynağı Custom Report Layout | 22 |
| `Use Email from Contact` | Boolean |  | İlgili kişinin e-postasını kullan | 23 |
| `Selected Contacts Filter` | Blob |  | Seçilen kişi sayısı süzgeci | 24 |
| `Email Body Layout Name` | Text | 250 | E-posta gövdesi düzeni adı | 27 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = 18 iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = 23 iken |

## Document Sending Profile

Belge gönderme profilleri (yazıcı, e-posta, elektronik belge)

> Tablo numarası 60. SQL adı: Business Central'da `[ŞİRKET ADI$Document Sending Profile$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Document Sending Profile]`.

> Base Application uygulamasının eklediği alanlar: `Electronic Service Flow`. SQL'de sütun adının sonuna `$437dbf0e-84ff-417a-965d-ed2bb9650972` eklenir.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Printer` | Option |  | Yazıcı kullanımı (0 Hayır, 1 Evet (ayarları sor), 2 Evet (varsayılan ayarlarla)) | 10 |
| `E-Mail` | Option |  | E-posta ile gönderme (0 Hayır, 1 Evet (ayarları sor), 2 Evet (varsayılan ayarlarla)) | 11 |
| `E-Mail Attachment` | Enum |  | E-posta eki (0 PDF, 1 Elektronik belge, 2 PDF ve elektronik belge) | 12 |
| `E-Mail Format` | Code | 20 | E-posta biçimi | 13 |
| `Disk` | Enum |  | Dosyaya kaydetme (0 Hayır, 1 PDF, 2 Elektronik belge, 3 PDF ve elektronik belge) | 15 |
| `Disk Format` | Code | 20 | Dosya biçimi | 16 |
| `Electronic Document` | Enum |  | Elektronik belge | 20 |
| `Electronic Format` | Code | 20 | Elektronik belge biçimi | 21 |
| `Default` | Boolean |  | Varsayılan | 30 |
| `Send To` | Enum |  | Gönderim yolu (0 Disk, 1 E-posta, 2 Yazdır, 3 Elektronik belge) | 50 |
| `Usage` | Enum |  | Kullanım yeri (0 Satış faturası, 1 Satış alacak dekontu, 3 Servis faturası, 4 Servis alacak dekontu, 5 Proje teklifi) | 51 |
| `One Related Party Selected` | Boolean |  | Tek taraf seçildi | 52 |
| `Combine Email Documents` | Boolean |  | E-posta belgelerini birleştir | 60 |
| `Electronic Service Flow` | Code | 20 | E-belge gönderen iş akışı kodu | 6102 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Mail Format` | [`Electronic Document Format`](#electronic-document-format) | Code ile eşleşir |
| `Disk Format` | [`Electronic Document Format`](#electronic-document-format) | Code ile eşleşir |
| `Electronic Format` | [`Electronic Document Format`](#electronic-document-format) | Code ile eşleşir |
| `Electronic Service Flow` | [`Workflow`](21-sistem.md#workflow) | Code ile eşleşir |

## Electronic Document Format

Elektronik belge biçimleri

> Tablo numarası 61. SQL adı: Business Central'da `[ŞİRKET ADI$Electronic Document Format$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Electronic Document Format]`.

**Birincil anahtar:** `Code`, `Usage`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Usage` | Enum |  | Kullanım yeri | 2 |
| `Description` | Text | 250 | Açıklama | 4 |
| `Codeunit ID` | Integer |  | Codeunit numarası | 5 |
| `Codeunit Caption` | Text | 250 | Codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 6 |
| `Delivery Codeunit ID` | Integer |  | Teslim codeunit numarası | 7 |
| `Delivery Codeunit Caption` | Text | 250 | Teslim codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 8 |

## Certificate of Supply

AB teslim belgeleri

> Tablo numarası 780. SQL adı: Business Central'da `[ŞİRKET ADI$Certificate of Supply$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Certificate of Supply]`.

**Birincil anahtar:** `Document Type`, `Document No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Satış sevkiyatı, 1 Servis sevkiyatı, 2 İade sevkiyatı) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 2 |
| `Status` | Option |  | Durum (0 Geçerli değil, 1 Zorunlu, 2 Alındı, 3 Alınmadı) | 3 |
| `No.` | Code | 20 | Numara | 4 |
| `Receipt Date` | Date |  | Teslim alma tarihi | 5 |
| `Printed` | Boolean |  | Yazdırıldı | 6 |
| `Customer/Vendor Name` | Text | 100 | Müşteri/satıcı adı | 7 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 8 |
| `Shipment/Posting Date` | Date |  | Sevk/kayıt tarihi | 9 |
| `Ship-to Country/Region Code` | Code | 10 | Sevk adresi: ülke/bölge kodu | 10 |
| `Customer/Vendor No.` | Code | 20 | Müşteri/satıcı numarası | 11 |
| `Vehicle Registration No.` | Text | 20 | Araç plakası | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | No. ile eşleşir; Document Type = Sales Shipment iken |
| `Document No.` | [`Return Shipment Header`](06-satinalma.md#return-shipment-header) | No. ile eşleşir; Document Type = Return Shipment iken |
| `Document No.` | [`Service Shipment Header`](15-servis.md#service-shipment-header) | No. ile eşleşir; Document Type = Service Shipment iken |

## Printer Selection

Kullanıcı ve rapora göre yazıcı seçimi

> Tablo numarası 78. SQL adı: Business Central'da `[Printer Selection$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[Printer Selection]`.

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `User ID`, `Report ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Code | 50 | Kullanıcı | 1 |
| `Report ID` | Integer |  | Rapor numarası | 2 |
| `Printer Name` | Text | 250 | Yazıcı adı | 3 |
| `Report Caption` | Text | 250 | Rapor adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 4 |
