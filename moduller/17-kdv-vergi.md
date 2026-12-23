# KDV ve Vergi Modülü

[← Ana sayfa](../README.md) · 43 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`VAT Entry`](#vat-entry) | KDV hareketleri | 75 |
| [`G/L Entry - VAT Entry Link`](#gl-entry---vat-entry-link) | Muhasebe kaydı ile KDV hareketinin bağı | 2 |
| [`VAT Posting Setup`](#vat-posting-setup) | KDV kayıt kurulumu: iş ve ürün grubuna göre oran ve hesaplar | 24 |
| [`VAT Business Posting Group`](#vat-business-posting-group) | KDV iş muhasebe grupları | 3 |
| [`VAT Product Posting Group`](#vat-product-posting-group) | KDV ürün muhasebe grupları | 3 |
| [`VAT Clause`](#vat-clause) | Faturaya yazılan KDV açıklama maddeleri | 5 |
| [`VAT Clause Translation`](#vat-clause-translation) | KDV açıklama maddelerinin çevirileri | 4 |
| [`VAT Setup`](#vat-setup) | KDV kurulumu (tek satır) | 12 |
| [`VAT Statement Template`](#vat-statement-template) | KDV beyanı şablonları | 6 |
| [`VAT Statement Name`](#vat-statement-name) | KDV beyanı adları | 4 |
| [`VAT Statement Line`](#vat-statement-line) | KDV beyanı satır tanımları | 20 |
| [`VAT Report Header`](#vat-report-header) | KDV raporu başlıkları | 25 |
| [`VAT Report Line`](#vat-report-line) | KDV raporu satırları | 24 |
| [`VAT Return Period`](#vat-return-period) | KDV beyan dönemleri | 10 |
| [`VAT Registration No. Format`](#vat-registration-no-format) | Ülkelere göre vergi numarası biçimleri | 3 |
| [`VAT Registration Log`](#vat-registration-log) | Vergi numarası doğrulama günlüğü | 16 |
| [`VAT Reporting Code`](#vat-reporting-code) | KDV raporlama kodları | 2 |
| [`Alt. Cust. VAT Reg.`](#alt-cust-vat-reg) | Müşterinin başka ülkelerdeki vergi numaraları | 6 |
| [`Tax Area`](#tax-area) | Satış vergisi bölgeleri (ABD ve Kanada) | 3 |
| [`Tax Area Line`](#tax-area-line) | Satış vergisi bölgesinin vergi idareleri | 4 |
| [`Tax Detail`](#tax-detail) | Satış vergisi oranları | 8 |
| [`Tax Group`](#tax-group) | Satış vergisi grupları | 3 |
| [`Tax Jurisdiction`](#tax-jurisdiction) | Satış vergisi idareleri | 15 |
| [`VAT Clause by Doc. Type`](#vat-clause-by-doc-type) | KDV açıklama maddesinin belge türüne göre metni | 4 |
| [`VAT Clause by Doc. Type Trans.`](#vat-clause-by-doc-type-trans) | Belge türüne göre KDV maddesi çevirileri | 5 |
| [`VAT Setup Posting Groups`](#vat-setup-posting-groups) | KDV kurulum sihirbazındaki ürün grupları | 10 |
| [`VAT Statement Report Line`](#vat-statement-report-line) | KDV beyanı raporunun hesaplanan satırları | 9 |
| [`VAT Report Setup`](#vat-report-setup) | KDV raporlama kurulumu (tek satır) | 24 |
| [`VAT Reports Configuration`](#vat-reports-configuration) | KDV raporu türüne göre çalışan uygulamalar | 14 |
| [`VAT Report Archive`](#vat-report-archive) | Gönderilen KDV raporlarının ileti ve yanıtları | 7 |
| [`VAT Report Error Log`](#vat-report-error-log) | KDV raporu denetiminin hataları | 2 |
| [`VAT Report Line Relation`](#vat-report-line-relation) | KDV raporu satırı ile KDV hareketinin bağı | 5 |
| [`ECSL VAT Report Line`](#ecsl-vat-report-line) | AB satış listesi satırları | 6 |
| [`ECSL VAT Report Line Relation`](#ecsl-vat-report-line-relation) | AB satış listesi satırı ile KDV hareketinin bağı | 3 |
| [`VAT Registration Log Details`](#vat-registration-log-details) | Vergi numarası doğrulamasında alan bazında sonuçlar | 8 |
| [`VAT Reg. No. Srv Config`](#vat-reg-no-srv-config) | AB vergi numarası doğrulama hizmetinin ayarı | 4 |
| [`VAT Reg. No. Srv. Template`](#vat-reg-no-srv-template) | Doğrulamada hangi bilgilerin karşılaştırılacağı | 9 |
| [`VAT Rate Change Setup`](#vat-rate-change-setup) | KDV oranı değişikliği aracının ayarları (tek satır) | 34 |
| [`VAT Rate Change Conversion`](#vat-rate-change-conversion) | KDV oranı değişikliğinde eski ve yeni gruplar | 4 |
| [`VAT Rate Change Log Entry`](#vat-rate-change-log-entry) | KDV oranı değişikliğinin değiştirdiği kayıtlar | 11 |
| [`Tax Area Translation`](#tax-area-translation) | Satış vergisi bölgesi adlarının çevirileri | 3 |
| [`Tax Jurisdiction Translation`](#tax-jurisdiction-translation) | Satış vergisi idaresi adlarının çevirileri | 3 |
| [`Tax Setup`](#tax-setup) | Satış vergisi kurulumu (tek satır) | 9 |

## VAT Entry

KDV hareketleri

> Tablo numarası 254. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Entry]`.

> Satışta matrah ve KDV eksi, alışta artı işaretlidir.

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
| `Type` | Enum |  | Tür (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 7 |
| `Base` | Decimal |  | Matrah | 8 |
| `Amount` | Decimal |  | Tutar | 9 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 10 |
| `Bill-to/Pay-to No.` | Code | 20 | Fatura kesilen müşteri veya ödeme yapılacak satıcı numarası | 12 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 13 |
| `User ID` | Code | 50 | Kullanıcı | 14 |
| `Source Code` | Code | 10 | Kaynak kodu | 15 |
| `Reason Code` | Code | 10 | Neden kodu | 16 |
| `Closed by Entry No.` | Integer |  | Kapatan kaydın numarası | 17 |
| `Closed` | Boolean |  | Kapandı | 18 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 19 |
| `Internal Ref. No.` | Text | 30 | İç referans numarası | 20 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 21 |
| `Unrealized Amount` | Decimal |  | Gerçekleşmemiş KDV tutarı | 22 |
| `Unrealized Base` | Decimal |  | Gerçekleşmemiş KDV matrahı | 23 |
| `Remaining Unrealized Amount` | Decimal |  | Kalan gerçekleşmemiş KDV tutarı | 24 |
| `Remaining Unrealized Base` | Decimal |  | Kalan gerçekleşmemiş KDV matrahı | 25 |
| `External Document No.` | Code | 35 | Dış belge numarası | 26 |
| `No. Series` | Code | 20 | Numara serisi | 28 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 29 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 30 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 31 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 32 |
| `Tax Jurisdiction Code` | Code | 10 | Vergi idaresi kodu | 33 |
| `Tax Group Used` | Code | 20 | Kullanılan vergi grubu | 34 |
| `Tax Type` | Option |  | Vergi türü (0 Satış vergisi, 1 Özel tüketim vergisi) | 35 |
| `Tax on Tax` | Boolean |  | Vergi üzerinden vergi | 36 |
| `Sales Tax Connection No.` | Integer |  | Satış vergisi bağlantı numarası | 37 |
| `Unrealized VAT Entry No.` | Integer |  | Gerçekleşmemiş KDV hareketi numarası | 38 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 39 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 40 |
| `Additional-Currency Amount` | Decimal |  | Tutar, ek raporlama para biriminde | 43 |
| `Additional-Currency Base` | Decimal |  | Matrah, ek raporlama para biriminde | 44 |
| `Add.-Currency Unrealized Amt.` | Decimal |  | Gerçekleşmemiş KDV tutarı, ek raporlama para biriminde | 45 |
| `Add.-Currency Unrealized Base` | Decimal |  | Gerçekleşmemiş KDV matrahı, ek raporlama para biriminde | 46 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 48 |
| `Add.-Curr. Rem. Unreal. Amount` | Decimal |  | Kalan gerçekleşmemiş KDV tutarı, ek raporlama para biriminde | 49 |
| `Add.-Curr. Rem. Unreal. Base` | Decimal |  | Kalan gerçekleşmemiş KDV matrahı, ek raporlama para biriminde | 50 |
| `VAT Difference` | Decimal |  | KDV farkı | 51 |
| `Add.-Curr. VAT Difference` | Decimal |  | KDV farkı, ek raporlama para biriminde | 52 |
| `Ship-to/Order Address Code` | Code | 10 | Sevk veya sipariş adresi kodu | 53 |
| `Document Date` | Date |  | Belge tarihi | 54 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 55 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 56 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 57 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 58 |
| `EU Service` | Boolean |  | AB hizmeti | 59 |
| `Base Before Pmt. Disc.` | Decimal |  | Peşin iskontosundan önceki matrah | 60 |
| `Source Currency VAT Amount` | Decimal |  | Kaynak para biriminde KDV tutarı | 70 |
| `Source Currency VAT Base` | Decimal |  | KDV matrahı, kaynak para biriminde | 71 |
| `Source Currency Code` | Code | 10 | Kaynak para birimi kodu | 74 |
| `Source Currency Factor` | Decimal |  | Kaynak para birimi çarpanı | 75 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 78 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 79 |
| `Realized Amount` | Decimal |  | Gerçekleşen KDV tutarı | 81 |
| `Realized Base` | Decimal |  | Gerçekleşen KDV matrahı | 82 |
| `Add.-Curr. Realized Amount` | Decimal |  | Gerçekleşen KDV tutarı, ek raporlama para biriminde | 83 |
| `Add.-Curr. Realized Base` | Decimal |  | Gerçekleşen KDV matrahı, ek raporlama para biriminde | 84 |
| `G/L Acc. No.` | Code | 20 | Ana hesap numarası | 85 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 86 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 95 |
| `Non-Deductible VAT %` | Decimal |  | İndirilemeyen KDV oranı (%) | 6200 |
| `Non-Deductible VAT Base` | Decimal |  | İndirilemeyen KDV matrahı | 6201 |
| `Non-Deductible VAT Amount` | Decimal |  | İndirilemeyen KDV tutarı | 6202 |
| `Non-Deductible VAT Base ACY` | Decimal |  | İndirilemeyen KDV matrahı, ek raporlama para biriminde | 6203 |
| `Non-Deductible VAT Amount ACY` | Decimal |  | İndirilemeyen KDV tutarı, ek raporlama para biriminde | 6204 |
| `Non-Deductible VAT Diff.` | Decimal |  | İndirilemeyen KDV farkı | 6205 |
| `Non-Deductible VAT Diff. ACY` | Decimal |  | İndirilemeyen KDV farkı, ek raporlama para biriminde | 6206 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Type = Purchase iken |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Type = Sale iken |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Closed by Entry No.` | [`VAT Entry`](#vat-entry) | Entry No. ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](#tax-group) | Code ile eşleşir |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Code ile eşleşir |
| `Tax Group Used` | [`Tax Group`](#tax-group) | Code ile eşleşir |
| `Unrealized VAT Entry No.` | [`VAT Entry`](#vat-entry) | Entry No. ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](#vat-product-posting-group) | Code ile eşleşir |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Bill-to/Pay-to No.; Type = Purchase iken |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Bill-to/Pay-to No.; Type = Sale iken |
| `Reversed by Entry No.` | [`VAT Entry`](#vat-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`VAT Entry`](#vat-entry) | Entry No. ile eşleşir |
| `Source Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `G/L Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |

## G/L Entry - VAT Entry Link

Muhasebe kaydı ile KDV hareketinin bağı

> Tablo numarası 253. SQL adı: Business Central'da `[ŞİRKET ADI$G_L Entry - VAT Entry Link$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L Entry - VAT Entry Link]`.

**Birincil anahtar:** `G/L Entry No.`, `VAT Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 1 |
| `VAT Entry No.` | Integer |  | KDV hareketi numarası | 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `VAT Entry No.` | [`VAT Entry`](#vat-entry) | Entry No. ile eşleşir |

## VAT Posting Setup

KDV kayıt kurulumu: iş ve ürün grubuna göre oran ve hesaplar

> Tablo numarası 325. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Posting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Posting Setup]`.

**Birincil anahtar:** `VAT Bus. Posting Group`, `VAT Prod. Posting Group`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 1 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 2 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 3 |
| `VAT %` | Decimal |  | KDV oranı (%) | 4 |
| `Unrealized VAT Type` | Option |  | Gerçekleşmemiş KDV türü (0 boş, 1 Yüzde, 2 İlk, 3 Son, 4 İlk (tamamen ödenince), 5 Son (tamamen ödenince)) | 5 |
| `Adjust for Payment Discount` | Boolean |  | Peşin iskontosunda KDV'yi düzelt | 6 |
| `Sales VAT Account` | Code | 20 | Satış KDV hesabı (hesaplanan KDV) | 7 |
| `Sales VAT Unreal. Account` | Code | 20 | Gerçekleşmemiş satış KDV hesabı | 8 |
| `Purchase VAT Account` | Code | 20 | Alış KDV hesabı (indirilecek KDV) | 9 |
| `Purch. VAT Unreal. Account` | Code | 20 | Gerçekleşmemiş alış KDV hesabı | 10 |
| `Reverse Chrg. VAT Acc.` | Code | 20 | Sorumlu sıfatıyla KDV hesabı | 11 |
| `Reverse Chrg. VAT Unreal. Acc.` | Code | 20 | Gerçekleşmemiş sorumlu sıfatıyla KDV hesabı | 12 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 13 |
| `EU Service` | Boolean |  | AB hizmeti | 14 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 15 |
| `Certificate of Supply Required` | Boolean |  | Teslim belgesi gerekli | 16 |
| `Tax Category` | Code | 10 | Vergi kategorisi | 17 |
| `Description` | Text | 100 | Açıklama | 20 |
| `Blocked` | Boolean |  | Bloke | 21 |
| `Sale VAT Reporting Code` | Code | 20 | Satış KDV raporlama kodu | 25 |
| `Purch. VAT Reporting Code` | Code | 20 | Alış KDV raporlama kodu | 26 |
| `Non-Deductible VAT %` | Decimal |  | İndirilemeyen KDV oranı (%) | 6200 |
| `Non-Ded. Purchase VAT Account` | Code | 20 | İndirilemeyen alış KDV hesabı | 6202 |
| `Allow Non-Deductible VAT` | Enum |  | İndirilemeyen KDV'ye izin ver (0 İzin verme, 1 İzin ver) | 6203 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](#vat-product-posting-group) | Code ile eşleşir |
| `Sales VAT Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Sales VAT Unreal. Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Purchase VAT Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Purch. VAT Unreal. Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Reverse Chrg. VAT Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Reverse Chrg. VAT Unreal. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](#vat-clause) | Code ile eşleşir |
| `Sale VAT Reporting Code` | [`VAT Reporting Code`](#vat-reporting-code) | Code ile eşleşir |
| `Purch. VAT Reporting Code` | [`VAT Reporting Code`](#vat-reporting-code) | Code ile eşleşir |
| `Non-Ded. Purchase VAT Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## VAT Business Posting Group

KDV iş muhasebe grupları

> Tablo numarası 323. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Business Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Business Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 10 |

## VAT Product Posting Group

KDV ürün muhasebe grupları

> Tablo numarası 324. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Product Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Product Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Last Modified DateTime` | DateTime |  | Son değişiklik tarihi ve saati | 8005 |

## VAT Clause

Faturaya yazılan KDV açıklama maddeleri

> Tablo numarası 560. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Clause$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Clause]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: PEPPOL `$e1966889-b5fb-4fda-a84c-ea71b590e1a9`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Description 2` | Text | 250 | Açıklamanın devamı | 3 |
| `Last Modified DateTime` | DateTime |  | Son değişiklik tarihi ve saati | 10 |
| `VATEX Code` | Code | 30 | KDV istisna nedeni kodu (VATEX); PEPPOL eklentisi | 37200 |

## VAT Clause Translation

KDV açıklama maddelerinin çevirileri

> Tablo numarası 561. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Clause Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Clause Translation]`.

**Birincil anahtar:** `VAT Clause Code`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Description 2` | Text | 250 | Açıklamanın devamı | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Clause Code` | [`VAT Clause`](#vat-clause) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## VAT Setup

KDV kurulumu (tek satır)

> Tablo numarası 189. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Enable Non-Deductible VAT` | Boolean |  | İndirilemeyen KDV'yi aç | 2 |
| `Use For Item Cost` | Boolean |  | Stok maliyetine eklensin | 3 |
| `Use For Fixed Asset Cost` | Boolean |  | Duran varlık maliyetine eklensin | 4 |
| `Use For Job Cost` | Boolean |  | Proje maliyetine eklensin | 5 |
| `Show Non-Ded. VAT In Lines` | Boolean |  | İndirilemeyen KDV'yi satırlarda göster | 10 |
| `Non-Deductible VAT Is Enabled` | Boolean |  | İndirilemeyen KDV açık | 11 |
| `Allow VAT Date From` | Date |  | KDV tarihine izin verilen ilk gün | 12 |
| `Allow VAT Date To` | Date |  | KDV tarihine izin verilen son gün | 13 |
| `Alt. Cust. VAT Reg. Consistent` | Enum |  | Alternatif vergi numarası tutarlılık denetimi | 21 |
| `Alt. Cust. VAT Reg. Doc.` | Enum |  | Belgede alternatif vergi numarası davranışı | 22 |
| `Ship-To Alt. Cust. VAT Reg.` | Enum |  | Sevk adresine göre alternatif vergi numarası | 23 |

## VAT Statement Template

KDV beyanı şablonları

> Tablo numarası 255. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Statement Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Statement Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `VAT Statement Report ID` | Integer |  | KDV beyan raporu numarası | 7 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 16 |
| `VAT Statement Report Caption` | Text | 250 | KDV beyan raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 17 |

## VAT Statement Name

KDV beyanı adları

> Tablo numarası 257. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Statement Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Statement Name]`.

**Birincil anahtar:** `Statement Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Statement Template Name` | Code | 10 | KDV beyanı şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Statement Template Name` | [`VAT Statement Template`](#vat-statement-template) | Name ile eşleşir |

## VAT Statement Line

KDV beyanı satır tanımları

> Tablo numarası 256. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Statement Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Statement Line]`.

**Birincil anahtar:** `Statement Template Name`, `Statement Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Statement Template Name` | Code | 10 | KDV beyanı şablonu adı | 1 |
| `Statement Name` | Code | 10 | KDV beyanı adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Row No.` | Code | 10 | Satırın raporda görünen numarası | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Type` | Enum |  | Tür (0 Hesap toplamı, 1 KDV hareketi toplamı, 2 Satır toplamı, 3 Açıklama) | 6 |
| `Account Totaling` | Text | 30 | Hesap toplamı | 7 |
| `Gen. Posting Type` | Enum |  | Genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 8 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 9 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 10 |
| `Row Totaling` | Text | 50 | Satır toplamı | 11 |
| `Amount Type` | Enum |  | Tutar türü (0 boş, 1 Tutar, 2 Matrah, 3 Gerçekleşmemiş tutar, 4 Gerçekleşmemiş matrah, 6 İndirilemeyen tutar, 7 İndirilemeyen matrah, 8 Tam tutar, 9 Tam matrah) | 12 |
| `Calculate with` | Option |  | Hesaplama işareti (0 Aynı işaret, 1 Ters işaret) | 13 |
| `Print` | Boolean |  | Yazdır | 14 |
| `Print with` | Option |  | Yazdırma işareti (0 Aynı işaret, 1 Ters işaret) | 15 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 16 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 17 |
| `Tax Jurisdiction Code` | Code | 10 | Vergi idaresi kodu | 18 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 19 |
| `Box No.` | Text | 30 | Beyan kutusu numarası | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Statement Template Name` | [`VAT Statement Template`](#vat-statement-template) | Name ile eşleşir |
| `Statement Name` | [`VAT Statement Name`](#vat-statement-name) | Name ile eşleşir; Statement Template Name = Statement Template Name |
| `Account Totaling` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](#vat-product-posting-group) | Code ile eşleşir |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Code ile eşleşir |

## VAT Report Header

KDV raporu başlıkları

> Tablo numarası 740. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Report Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Report Header]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: VAT Group Management `$c50a4bf0-db51-4ad2-88d5-fe2287da0eb8`.

**Birincil anahtar:** `VAT Report Config. Code`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `VAT Report Config. Code` | Enum |  | KDV raporu yapılandırma kodu (0 AB satış listesi, 1 KDV beyannamesi, 2 Intrastat raporu, 5010 Hizmet beyanı) | 2 |
| `VAT Report Type` | Option |  | KDV raporu türü (0 Standart, 1 Düzeltme, 2 Ek) | 3 |
| `Start Date` | Date |  | Başlangıç tarihi | 4 |
| `End Date` | Date |  | Bitiş tarihi | 5 |
| `Status` | Enum |  | Durum (0 Açık, 1 Serbest bırakıldı, 2 Gönderildi, 3 Kabul edildi, 4 Kapandı, 5 Reddedildi, 6 İptal edildi) | 6 |
| `No. Series` | Code | 20 | Numara serisi | 8 |
| `Original Report No.` | Code | 20 | İlk rapor numarası | 9 |
| `Period Type` | Option |  | Dönem türü (0 boş, 1 boş, 2 Ay, 3 Çeyrek, 4 Yıl, 5 İki aylık, 6 Yarım yıl, 7 Yarım ay, 8 Haftalık) | 10 |
| `Period No.` | Integer |  | Dönem numarası | 11 |
| `Period Year` | Integer |  | Dönem yılı | 12 |
| `Message Id` | Text | 250 | Mesaj numarası | 13 |
| `Statement Template Name` | Code | 10 | KDV beyanı şablonu adı | 14 |
| `Statement Name` | Code | 10 | KDV beyanı adı | 15 |
| `VAT Report Version` | Code | 10 | KDV raporu sürümü | 16 |
| `Submitted By` | Guid |  | Gönderen kullanıcı | 17 |
| `Submitted Date` | Date |  | Gönderme tarihi | 18 |
| `Return Period No.` | Code | 20 | Beyan dönemi numarası | 19 |
| `Additional Information` | Code | 50 | Ek bilgi | 30 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 31 |
| `Country/Region Filter` | Text | 250 | Ülke/bölge süzgeci | 32 |
| `Amounts in Add. Rep. Currency` | Boolean |  | Tutarlar ek raporlama para biriminde | 100 |
| `VAT Group Return` | Boolean |  | KDV grubu beyanı; VAT Group Management eklentisi | 4700 |
| `VAT Group Status` | Text | 20 | KDV grubu durumu; VAT Group Management eklentisi | 4701 |
| `VAT Group Settlement Posted` | Boolean |  | KDV grubu mahsubu kaydedildi; VAT Group Management eklentisi | 4702 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Report Config. Code` | [`VAT Reports Configuration`](#vat-reports-configuration) | VAT Report Type ile eşleşir |
| `Statement Template Name` | [`VAT Statement Template`](#vat-statement-template) | Name ile eşleşir |
| `Statement Name` | [`VAT Statement Name`](#vat-statement-name) | Name ile eşleşir; Statement Template Name = Statement Template Name |
| `VAT Report Version` | [`VAT Reports Configuration`](#vat-reports-configuration) | VAT Report Version ile eşleşir; VAT Report Type = VAT Report Config. Code |
| `Submitted By` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |

## VAT Report Line

KDV raporu satırları

> Tablo numarası 741. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Report Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Report Line]`.

**Birincil anahtar:** `VAT Report No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Report No.` | Code | 20 | KDV raporu numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 6 |
| `Type` | Enum |  | Tür (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 7 |
| `Base` | Decimal |  | Matrah | 8 |
| `Amount` | Decimal |  | Tutar | 9 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 10 |
| `Bill-to/Pay-to No.` | Code | 20 | Fatura kesilen müşteri veya ödeme yapılacak satıcı numarası | 12 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 13 |
| `Source Code` | Code | 10 | Kaynak kodu | 15 |
| `Reason Code` | Code | 10 | Neden kodu | 16 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 19 |
| `Internal Ref. No.` | Text | 30 | İç referans numarası | 20 |
| `Unrealized Amount` | Decimal |  | Gerçekleşmemiş KDV tutarı | 22 |
| `Unrealized Base` | Decimal |  | Gerçekleşmemiş KDV matrahı | 23 |
| `External Document No.` | Code | 35 | Dış belge numarası | 26 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 39 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 40 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 55 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 56 |
| `Record Identifier` | Code | 30 | Kayıt tanımlayıcısı | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](#vat-report-header) | No. ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Type = Purchase iken |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Type = Sale iken |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](#vat-product-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |

## VAT Return Period

KDV beyan dönemleri

> Tablo numarası 737. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Return Period$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Return Period]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `No. Series` | Code | 20 | Numara serisi | 2 |
| `Period Key` | Code | 10 | Dönem anahtarı | 3 |
| `Start Date` | Date |  | Başlangıç tarihi | 4 |
| `End Date` | Date |  | Bitiş tarihi | 5 |
| `Due Date` | Date |  | Vade tarihi | 6 |
| `Status` | Option |  | Durum (0 Açık, 1 Kapandı) | 7 |
| `Received Date` | Date |  | Alındığı tarih | 8 |
| `VAT Return No.` | Code | 20 | KDV beyanı numarası | 20 |
| `VAT Return Status` | Enum |  | KDV beyanı durumu (0 Açık, 1 Serbest bırakıldı, 2 Gönderildi, 3 Kabul edildi, 4 Kapandı, 5 Reddedildi, 6 İptal edildi); FlowField, SQL'de yok, kaynağı VAT Report Header | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Return No.` | [`VAT Report Header`](#vat-report-header) | No. ile eşleşir; No. = VAT Return No.; VAT Return No. ≠ '' iken |

## VAT Registration No. Format

Ülkelere göre vergi numarası biçimleri

> Tablo numarası 381. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Registration No_ Format$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Registration No_ Format]`.

**Birincil anahtar:** `Country/Region Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Format` | Text | 20 | Biçim | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## VAT Registration Log

Vergi numarası doğrulama günlüğü

> Tablo numarası 249. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Registration Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Registration Log]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 2 |
| `Account Type` | Enum |  | Hesap türü (0 Müşteri, 1 Satıcı, 2 İlgili kişi, 3 Şirket bilgileri) | 3 |
| `Account No.` | Code | 20 | Hesap numarası | 4 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 5 |
| `User ID` | Code | 50 | Kullanıcı | 6 |
| `Status` | Option |  | Durum (0 Doğrulanmadı, 1 Geçerli, 2 Geçersiz) | 10 |
| `Verified Name` | Text | 150 | Doğrulanan ad | 11 |
| `Verified Address` | Text | 150 | Doğrulanan adres | 12 |
| `Verified Date` | DateTime |  | Doğrulama tarihi | 13 |
| `Request Identifier` | Text | 200 | Sorgu tanımlayıcısı | 14 |
| `Verified Street` | Text | 50 | Doğrulanan sokak | 15 |
| `Verified Postcode` | Text | 20 | Doğrulanan posta kodu | 16 |
| `Verified City` | Text | 30 | Doğrulanan il/ilçe | 17 |
| `Details Status` | Enum |  | Ayrıntı durumu (0 Doğrulanmadı, 1 Geçerli, 2 Geçersiz, 3 Kısmen geçerli, 4 Yok sayıldı) | 18 |
| `Template` | Code | 20 | Şablon | 19 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Template` | [`VAT Reg. No. Srv. Template`](#vat-reg-no-srv-template) | Code ile eşleşir |

## VAT Reporting Code

KDV raporlama kodları

> Tablo numarası 344. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Reporting Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Reporting Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |

## Alt. Cust. VAT Reg.

Müşterinin başka ülkelerdeki vergi numaraları

> Tablo numarası 213. SQL adı: Business Central'da `[ŞİRKET ADI$Alt_ Cust_ VAT Reg_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Alt_ Cust_ VAT Reg_]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `VAT Country/Region Code` | Code | 10 | KDV ülke/bölge kodu | 3 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 4 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 5 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `VAT Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](#vat-business-posting-group) | Code ile eşleşir |

## Tax Area

Satış vergisi bölgeleri (ABD ve Kanada)

> Tablo numarası 318. SQL adı: Business Central'da `[ŞİRKET ADI$Tax Area$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tax Area]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 10 |

## Tax Area Line

Satış vergisi bölgesinin vergi idareleri

> Tablo numarası 319. SQL adı: Business Central'da `[ŞİRKET ADI$Tax Area Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tax Area Line]`.

**Birincil anahtar:** `Tax Area`, `Tax Jurisdiction Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Tax Area` | Code | 20 | Vergi bölgesi | 1 |
| `Tax Jurisdiction Code` | Code | 10 | Vergi idaresi kodu | 2 |
| `Jurisdiction Description` | Text | 100 | Vergi idaresi açıklaması; FlowField, SQL'de yok, kaynağı Tax Jurisdiction | 3 |
| `Calculation Order` | Integer |  | Hesaplama sırası | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Tax Area` | [`Tax Area`](#tax-area) | Code ile eşleşir |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Code ile eşleşir |

## Tax Detail

Satış vergisi oranları

> Tablo numarası 322. SQL adı: Business Central'da `[ŞİRKET ADI$Tax Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tax Detail]`.

**Birincil anahtar:** `Tax Jurisdiction Code`, `Tax Group Code`, `Tax Type`, `Effective Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Tax Jurisdiction Code` | Code | 10 | Vergi idaresi kodu | 1 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 2 |
| `Tax Type` | Option |  | Vergi türü (0 Satış vergisi, 1 Özel tüketim vergisi) | 3 |
| `Maximum Amount/Qty.` | Decimal |  | En yüksek tutar/miktar | 4 |
| `Tax Below Maximum` | Decimal |  | Sınır altındaki vergi oranı | 5 |
| `Tax Above Maximum` | Decimal |  | Sınır üstündeki vergi oranı | 6 |
| `Effective Date` | Date |  | Yürürlük tarihi | 7 |
| `Calculate Tax on Tax` | Boolean |  | Vergi üzerinden vergi hesapla | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](#tax-group) | Code ile eşleşir |

## Tax Group

Satış vergisi grupları

> Tablo numarası 321. SQL adı: Business Central'da `[ŞİRKET ADI$Tax Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tax Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Last Modified DateTime` | DateTime |  | Son değişiklik tarihi ve saati | 8005 |

## Tax Jurisdiction

Satış vergisi idareleri

> Tablo numarası 320. SQL adı: Business Central'da `[ŞİRKET ADI$Tax Jurisdiction$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tax Jurisdiction]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Tax Account (Sales)` | Code | 20 | Satış vergisi hesabı | 3 |
| `Tax Account (Purchases)` | Code | 20 | Alış vergisi hesabı | 4 |
| `Report-to Jurisdiction` | Code | 10 | Raporlanan vergi idaresi | 5 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 6 |
| `Tax Group Filter` | Code | 20 | Vergi grubu süzgeci; FlowFilter, SQL'de yok | 7 |
| `Unreal. Tax Acc. (Sales)` | Code | 20 | Gerçekleşmemiş satış vergisi hesabı | 8 |
| `Unreal. Tax Acc. (Purchases)` | Code | 20 | Gerçekleşmemiş alış vergisi hesabı | 9 |
| `Reverse Charge (Purchases)` | Code | 20 | Alışta sorumlu sıfatıyla vergi hesabı | 10 |
| `Unreal. Rev. Charge (Purch.)` | Code | 20 | Alışta gerçekleşmemiş sorumlu sıfatıyla vergi hesabı | 11 |
| `Unrealized VAT Type` | Option |  | Gerçekleşmemiş KDV türü (0 boş, 1 Yüzde, 2 İlk, 3 Son, 4 İlk (tamamen ödenince), 5 Son (tamamen ödenince)) | 12 |
| `Calculate Tax on Tax` | Boolean |  | Vergi üzerinden vergi hesapla | 13 |
| `Adjust for Payment Discount` | Boolean |  | Peşin iskontosunda KDV'yi düzelt | 14 |
| `Name` | Text | 30 | Ad | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Tax Account (Sales)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Tax Account (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Report-to Jurisdiction` | [`Tax Jurisdiction`](#tax-jurisdiction) | Code ile eşleşir |
| `Unreal. Tax Acc. (Sales)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Unreal. Tax Acc. (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Reverse Charge (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Unreal. Rev. Charge (Purch.)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## VAT Clause by Doc. Type

KDV açıklama maddesinin belge türüne göre metni

> Tablo numarası 562. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Clause by Doc_ Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Clause by Doc_ Type]`.

**Birincil anahtar:** `VAT Clause Code`, `Document Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 1 |
| `Document Type` | Enum |  | Belge türü (2 Fatura, 3 Alacak dekontu, 4 İhtar, 5 Gecikme faizi belgesi) | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Description 2` | Text | 250 | Açıklamanın devamı | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Clause Code` | [`VAT Clause`](#vat-clause) | Code ile eşleşir |

## VAT Clause by Doc. Type Trans.

Belge türüne göre KDV maddesi çevirileri

> Tablo numarası 563. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Clause by Doc_ Type Trans_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Clause by Doc_ Type Trans_]`.

**Birincil anahtar:** `VAT Clause Code`, `Document Type`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 1 |
| `Document Type` | Enum |  | Belge türü (2 Fatura, 3 Alacak dekontu, 4 İhtar, 5 Gecikme faizi belgesi) | 2 |
| `Language Code` | Code | 10 | Dil kodu | 3 |
| `Description` | Text | 250 | Açıklama | 4 |
| `Description 2` | Text | 250 | Açıklamanın devamı | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Clause Code` | [`VAT Clause`](#vat-clause) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## VAT Setup Posting Groups

KDV kurulum sihirbazındaki ürün grupları

> Tablo numarası 1877. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Setup Posting Groups$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Setup Posting Groups]`.

**Birincil anahtar:** `VAT Prod. Posting Group`, `Default`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 2 |
| `VAT %` | Decimal |  | KDV oranı (%) | 4 |
| `Sales VAT Account` | Code | 20 | Satış KDV hesabı (hesaplanan KDV) | 7 |
| `Purchase VAT Account` | Code | 20 | Alış KDV hesabı (indirilecek KDV) | 9 |
| `Reverse Chrg. VAT Acc.` | Code | 20 | Sorumlu sıfatıyla KDV hesabı | 11 |
| `VAT Prod. Posting Grp Desc.` | Text | 100 | KDV ürün grubunun açıklaması | 18 |
| `VAT Clause Desc` | Text | 250 | KDV açıklama maddesi | 19 |
| `Selected` | Boolean |  | Seçildi | 22 |
| `Application Type` | Option |  | Uygulandığı yer (0 boş, 1 Stoklar, 2 Hizmetler) | 23 |
| `Default` | Boolean |  | Varsayılan | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sales VAT Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Purchase VAT Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Reverse Chrg. VAT Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## VAT Statement Report Line

KDV beyanı raporunun hesaplanan satırları

> Tablo numarası 742. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Statement Report Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Statement Report Line]`.

**Birincil anahtar:** `VAT Report No.`, `VAT Report Config. Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Report No.` | Code | 20 | KDV raporu numarası | 1 |
| `VAT Report Config. Code` | Enum |  | KDV raporu yapılandırma kodu (0 AB satış listesi, 1 KDV beyannamesi, 2 Intrastat raporu, 5010 Hizmet beyanı) | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Row No.` | Code | 10 | Satırın raporda görünen numarası | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Box No.` | Text | 30 | Beyan kutusu numarası | 6 |
| `Base` | Decimal |  | Matrah | 7 |
| `Amount` | Decimal |  | Tutar | 8 |
| `Note` | Text | 250 | Not | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](#vat-report-header) | No. ile eşleşir |
| `VAT Report Config. Code` | [`VAT Reports Configuration`](#vat-reports-configuration) | VAT Report Type ile eşleşir |

## VAT Report Setup

KDV raporlama kurulumu (tek satır)

> Tablo numarası 743. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Report Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Report Setup]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: VAT Group Management `$c50a4bf0-db51-4ad2-88d5-fe2287da0eb8`.

**Birincil anahtar:** `Primary key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary key` | Code | 10 | Birincil anahtar | 1 |
| `No. Series` | Code | 20 | Numara serisi | 2 |
| `Modify Submitted Reports` | Boolean |  | Gönderilmiş raporun değişmesine izin ver | 3 |
| `VAT Return No. Series` | Code | 20 | KDV beyannamesi numara serisi | 4 |
| `VAT Return Period No. Series` | Code | 20 | KDV beyan dönemi numara serisi | 20 |
| `Report Version` | Code | 10 | Rapor sürümü | 21 |
| `Update Period Job Frequency` | Option |  | Dönemleri güncelleme sıklığı (0 Hiçbir zaman, 1 Günlük, 2 Haftalık) | 23 |
| `Manual Receive Period CU ID` | Integer |  | Dönemleri elle alan codeunit numarası | 24 |
| `Manual Receive Period CU Cap` | Text | 250 | Dönemleri elle alan codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 25 |
| `Auto Receive Period CU ID` | Integer |  | Dönemleri kendiliğinden alan codeunit numarası | 26 |
| `Auto Receive Period CU Cap` | Text | 250 | Dönemleri kendiliğinden alan codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 27 |
| `Receive Submitted Return CU ID` | Integer |  | Gönderilen beyanı alan codeunit numarası | 28 |
| `Receive Submitted Return CUCap` | Text | 250 | Gönderilen beyanı alan codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 29 |
| `Period Reminder Calculation` | DateFormula |  | Dönem hatırlatma formülü | 30 |
| `Report VAT Base` | Boolean |  | Matrahı raporla | 31 |
| `Report VAT Note` | Boolean |  | KDV notunu raporla | 32 |
| `VAT Group Role` | Enum |  | KDV grubundaki rol; VAT Group Management eklentisi | 4700 |
| `Group Member ID` | Guid |  | KDV grubu üye kimliği; VAT Group Management eklentisi | 4702 |
| `Group Representative API URL` | Text | 250 | Grup temsilcisinin API adresi; VAT Group Management eklentisi | 4703 |
| `Group Representative Company` | Text | 30 | Grup temsilcisinin şirketi; VAT Group Management eklentisi | 4707 |
| `Client Secret Key` | Guid |  | İstemci gizli bilgisinin saklama anahtarı; VAT Group Management eklentisi | 4709 |
| `Redirect URL` | Text | 250 | Yönlendirme adresi; VAT Group Management eklentisi | 4712 |
| `Group Settlement Account` | Code | 20 | KDV grubu mahsup hesabı; VAT Group Management eklentisi | 4714 |
| `VAT Settlement Account` | Code | 20 | KDV mahsup hesabı; VAT Group Management eklentisi | 4715 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `VAT Return No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `VAT Return Period No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Report Version` | [`VAT Reports Configuration`](#vat-reports-configuration) | VAT Report Version ile eşleşir |
| `Group Settlement Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `VAT Settlement Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## VAT Reports Configuration

KDV raporu türüne göre çalışan uygulamalar

> Tablo numarası 746. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Reports Configuration$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Reports Configuration]`.

**Birincil anahtar:** `VAT Report Type`, `VAT Report Version`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Report Type` | Enum |  | KDV raporu türü (0 AB satış listesi, 1 KDV beyannamesi, 2 Intrastat raporu, 5010 Hizmet beyanı) | 1 |
| `VAT Report Version` | Code | 10 | KDV raporu sürümü | 2 |
| `Suggest Lines Codeunit ID` | Integer |  | Satır öneren codeunit numarası | 3 |
| `Suggest Lines Codeunit Caption` | Text | 250 | Satır öneren codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 4 |
| `Content Codeunit ID` | Integer |  | İçeriği üreten codeunit numarası | 5 |
| `Content Codeunit Caption` | Text | 250 | İçeriği üreten codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 6 |
| `Submission Codeunit ID` | Integer |  | Gönderen codeunit numarası | 7 |
| `Submission Codeunit Caption` | Text | 250 | Gönderen codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 8 |
| `Response Handler Codeunit ID` | Integer |  | Yanıtı işleyen codeunit numarası | 9 |
| `Resp. Handler Codeunit Caption` | Text | 250 | Yanıtı işleyen codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 10 |
| `Validate Codeunit ID` | Integer |  | Doğrulayan codeunit numarası | 11 |
| `Validate Codeunit Caption` | Text | 250 | Doğrulayan codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 12 |
| `VAT Statement Template` | Code | 10 | KDV beyanı şablonu | 13 |
| `VAT Statement Name` | Code | 10 | KDV beyanı adı | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Statement Template` | [`VAT Statement Template`](#vat-statement-template) | Name ile eşleşir |
| `VAT Statement Name` | [`VAT Statement Name`](#vat-statement-name) | Name ile eşleşir |

## VAT Report Archive

Gönderilen KDV raporlarının ileti ve yanıtları

> Tablo numarası 747. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Report Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Report Archive]`.

**Birincil anahtar:** `VAT Report Type`, `VAT Report No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Report Type` | Enum |  | KDV raporu türü (0 AB satış listesi, 1 KDV beyannamesi, 2 Intrastat raporu, 5010 Hizmet beyanı) | 1 |
| `VAT Report No.` | Code | 20 | KDV raporu numarası | 2 |
| `Submitted By` | Code | 50 | Gönderen kullanıcı | 4 |
| `Submission Message BLOB` | Blob |  | Gönderilen ileti | 5 |
| `Submittion Date` | Date |  | Gönderme tarihi | 6 |
| `Response Message BLOB` | Blob |  | Alınan yanıt | 7 |
| `Response Received Date` | DateTime |  | Yanıtın alındığı tarih | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](#vat-report-header) | No. ile eşleşir |
| `Submitted By` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## VAT Report Error Log

KDV raporu denetiminin hataları

> Tablo numarası 745. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Report Error Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Report Error Log]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Error Message` | Text | 250 | Hata iletisi | 2 |

## VAT Report Line Relation

KDV raporu satırı ile KDV hareketinin bağı

> Tablo numarası 744. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Report Line Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Report Line Relation]`.

**Birincil anahtar:** `VAT Report No.`, `VAT Report Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Report No.` | Code | 20 | KDV raporu numarası | 1 |
| `VAT Report Line No.` | Integer |  | KDV raporu satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Table No.` | Integer |  | Tablo numarası | 10 |
| `Entry No.` | Integer |  | Kayıt numarası | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `VAT Report No.` | [`VAT Report Header`](#vat-report-header) | No. ile eşleşir |
| `VAT Report Line No.` | [`VAT Report Line`](#vat-report-line) | Line No. ile eşleşir |

## ECSL VAT Report Line

AB satış listesi satırları

> Tablo numarası 362. SQL adı: Business Central'da `[ŞİRKET ADI$ECSL VAT Report Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$ECSL VAT Report Line]`.

**Birincil anahtar:** `Report No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 1 |
| `Report No.` | Code | 20 | Rapor numarası | 2 |
| `Country Code` | Code | 10 | Ülke kodu | 3 |
| `Customer VAT Reg. No.` | Text | 20 | Müşterinin vergi numarası | 4 |
| `Total Value Of Supplies` | Decimal |  | Teslimlerin toplam değeri | 5 |
| `Transaction Indicator` | Option |  | İşlem göstergesi (0 Firmaya mal, 1 boş, 2 Üçgen ticaret, 3 Firmaya hizmet) | 6 |

## ECSL VAT Report Line Relation

AB satış listesi satırı ile KDV hareketinin bağı

> Tablo numarası 143. SQL adı: Business Central'da `[ŞİRKET ADI$ECSL VAT Report Line Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$ECSL VAT Report Line Relation]`.

**Birincil anahtar:** `VAT Entry No.`, `ECSL Line No.`, `ECSL Report No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `VAT Entry No.` | Integer |  | KDV hareketi numarası | 1 |
| `ECSL Line No.` | Integer |  | AB satış listesi satır numarası | 2 |
| `ECSL Report No.` | Code | 20 | AB satış listesi rapor numarası | 3 |

## VAT Registration Log Details

Vergi numarası doğrulamasında alan bazında sonuçlar

> Tablo numarası 227. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Registration Log Details$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Registration Log Details]`.

**Birincil anahtar:** `Log Entry No.`, `Field Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Log Entry No.` | Integer |  | Günlük kaydı numarası | 1 |
| `Field Name` | Enum |  | Alan adı (0 Ad, 1 Adres, 2 Sokak, 3 Posta kodu, 4 Şehir) | 2 |
| `Account Type` | Enum |  | Hesap türü (0 Müşteri, 1 Satıcı, 2 İlgili kişi, 3 Şirket bilgileri) | 10 |
| `Account No.` | Code | 20 | Hesap numarası | 11 |
| `Requested` | Text | 150 | Sorgulanan değer | 20 |
| `Response` | Text | 150 | Hizmetin yanıtı | 21 |
| `Current Value` | Text | 150 | Karttaki değer | 22 |
| `Status` | Enum |  | Durum (0 Geçersiz, 1 Kabul edildi, 2 Uygulandı, 3 Geçerli) | 23 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Log Entry No.` | [`VAT Registration Log`](#vat-registration-log) | Entry No. ile eşleşir |

## VAT Reg. No. Srv Config

AB vergi numarası doğrulama hizmetinin ayarı

> Tablo numarası 248. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Reg_ No_ Srv Config$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Reg_ No_ Srv Config]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Enabled` | Boolean |  | Etkin | 2 |
| `Service Endpoint` | Text | 250 | Hizmet adresi | 3 |
| `Default Template Code` | Code | 20 | Varsayılan şablon kodu | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default Template Code` | [`VAT Reg. No. Srv. Template`](#vat-reg-no-srv-template) | Code ile eşleşir |

## VAT Reg. No. Srv. Template

Doğrulamada hangi bilgilerin karşılaştırılacağı

> Tablo numarası 226. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Reg_ No_ Srv_ Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Reg_ No_ Srv_ Template]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 10 |
| `Account Type` | Enum |  | Hesap türü (0 Yok, 1 Müşteri, 2 Satıcı, 3 İlgili kişi) | 11 |
| `Account No.` | Code | 20 | Hesap numarası | 12 |
| `Validate Name` | Boolean |  | Adı doğrula | 20 |
| `Validate Street` | Boolean |  | Sokağı doğrula | 21 |
| `Validate City` | Boolean |  | İl/ilçeyi doğrula | 22 |
| `Validate Post Code` | Boolean |  | Posta kodunu doğrula | 23 |
| `Ignore Details` | Boolean |  | Ayrıntıları yok say | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## VAT Rate Change Setup

KDV oranı değişikliği aracının ayarları (tek satır)

> Tablo numarası 550. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Rate Change Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Rate Change Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Update Gen. Prod. Post. Groups` | Option |  | Genel ürün gruplarını güncelle (0 KDV ürün muhasebe grubu, 1 boş, 2 boş, 3 Hayır) | 10 |
| `Update G/L Accounts` | Option |  | Ana hesapları güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 15 |
| `Update Items` | Option |  | Stok kartlarını güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 17 |
| `Update Item Templates` | Option |  | Stok şablonlarını güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 18 |
| `Update Item Charges` | Option |  | Ek maliyetleri güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 19 |
| `Update Resources` | Option |  | Kaynakları güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 21 |
| `Update Gen. Journal Lines` | Option |  | Genel günlük satırlarını güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 30 |
| `Update Gen. Journal Allocation` | Option |  | Günlük dağıtımlarını güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 31 |
| `Update Std. Gen. Jnl. Lines` | Option |  | Standart günlük satırlarını güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 32 |
| `Update Res. Journal Lines` | Option |  | Kaynak günlüğü satırlarını güncelle (0 boş, 1 Genel ürün muhasebe grubu, 2 boş, 3 Hayır) | 33 |
| `Update Job Journal Lines` | Option |  | Proje günlüğü satırlarını güncelle (0 boş, 1 Genel ürün muhasebe grubu, 2 boş, 3 Hayır) | 35 |
| `Update Requisition Lines` | Option |  | Talep satırlarını güncelle (0 boş, 1 Genel ürün muhasebe grubu, 2 boş, 3 Hayır) | 37 |
| `Update Std. Item Jnl. Lines` | Option |  | Standart stok günlüğünü güncelle (0 boş, 1 Genel ürün muhasebe grubu, 2 boş, 3 Hayır) | 39 |
| `Update Sales Documents` | Option |  | Satış belgelerini güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 50 |
| `Update Purchase Documents` | Option |  | Satınalma belgelerini güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 55 |
| `Update Reminders` | Option |  | İhtarları güncelle (0 KDV ürün muhasebe grubu, 1 boş, 2 boş, 3 Hayır) | 70 |
| `Update Finance Charge Memos` | Option |  | Gecikme faizi belgelerini güncelle (0 KDV ürün muhasebe grubu, 1 boş, 2 boş, 3 Hayır) | 75 |
| `VAT Rate Change Tool Completed` | Boolean |  | Oran değişikliği aracı tamamlandı | 90 |
| `Ignore Status on Sales Docs.` | Boolean |  | Satış belgelerinde durumu yok say | 91 |
| `Ignore Status on Purch. Docs.` | Boolean |  | Satınalma belgelerinde durumu yok say | 92 |
| `Perform Conversion` | Boolean |  | Dönüştürmeyi gerçekten yap | 93 |
| `Item Filter` | Text | 250 | Stok süzgeci | 100 |
| `Account Filter` | Text | 250 | Hesap süzgeci | 101 |
| `Resource Filter` | Text | 250 | Kaynak süzgeci | 102 |
| `Update Unit Price For G/L Acc.` | Boolean |  | Ana hesap satırlarında birim fiyatı güncelle | 110 |
| `Upd. Unit Price For Item Chrg.` | Boolean |  | Ek maliyet satırlarında birim fiyatı güncelle | 111 |
| `Upd. Unit Price For FA` | Boolean |  | Duran varlık satırlarında birim fiyatı güncelle | 112 |
| `Update Production Orders` | Option |  | Üretim emirlerini güncelle (0 boş, 1 Genel ürün muhasebe grubu, 2 boş, 3 Hayır) | 60 |
| `Update Work Centers` | Option |  | İş merkezlerini güncelle (0 boş, 1 Genel ürün muhasebe grubu, 2 boş, 3 Hayır) | 62 |
| `Update Machine Centers` | Option |  | Makineleri güncelle (0 boş, 1 Genel ürün muhasebe grubu, 2 boş, 3 Hayır) | 64 |
| `Update Service Docs.` | Option |  | Servis belgelerini güncelle (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu, 2 İkisi, 3 Hayır) | 41 |
| `Update Serv. Price Adj. Detail` | Option |  | Servis fiyat düzeltmelerini güncelle (0 boş, 1 Genel ürün muhasebe grubu, 2 boş, 3 Hayır) | 43 |
| `Ignore Status on Service Docs.` | Boolean |  | Servis belgelerinde durumu yok say | 103 |

## VAT Rate Change Conversion

KDV oranı değişikliğinde eski ve yeni gruplar

> Tablo numarası 551. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Rate Change Conversion$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Rate Change Conversion]`.

**Birincil anahtar:** `Type`, `From Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Option |  | Tür (0 KDV ürün muhasebe grubu, 1 Genel ürün muhasebe grubu) | 1 |
| `From Code` | Code | 20 | Eski kod | 2 |
| `To Code` | Code | 20 | Yeni kod | 3 |
| `Converted Date` | Date |  | Dönüştürme tarihi | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `From Code` | [`VAT Product Posting Group`](#vat-product-posting-group) | Code ile eşleşir; Type = VAT Prod. Posting Group iken |
| `From Code` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir; Type = Gen. Prod. Posting Group iken |
| `To Code` | [`VAT Product Posting Group`](#vat-product-posting-group) | Code ile eşleşir; Type = VAT Prod. Posting Group iken |
| `To Code` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir; Type = Gen. Prod. Posting Group iken |

## VAT Rate Change Log Entry

KDV oranı değişikliğinin değiştirdiği kayıtlar

> Tablo numarası 552. SQL adı: Business Central'da `[ŞİRKET ADI$VAT Rate Change Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$VAT Rate Change Log Entry]`.

**Birincil anahtar:** `Converted Date`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Converted Date` | Date |  | Dönüştürme tarihi | 1 |
| `Entry No.` | BigInteger |  | Kayıt numarası | 2 |
| `Table ID` | Integer |  | Tablo numarası | 10 |
| `Table Caption` | Text | 80 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObj | 11 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 20 |
| `Old Gen. Prod. Posting Group` | Code | 20 | Eski genel ürün muhasebe grubu | 30 |
| `New Gen. Prod. Posting Group` | Code | 20 | Yeni genel ürün muhasebe grubu | 31 |
| `Old VAT Prod. Posting Group` | Code | 20 | Eski KDV ürün muhasebe grubu | 32 |
| `New VAT Prod. Posting Group` | Code | 20 | Yeni KDV ürün muhasebe grubu | 33 |
| `Converted` | Boolean |  | Dönüştürüldü | 40 |
| `Description` | Text | 250 | Açıklama | 50 |

## Tax Area Translation

Satış vergisi bölgesi adlarının çevirileri

> Tablo numarası 316. SQL adı: Business Central'da `[ŞİRKET ADI$Tax Area Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tax Area Translation]`.

**Birincil anahtar:** `Tax Area Code`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Tax Area Code` | [`Tax Area`](#tax-area) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Tax Jurisdiction Translation

Satış vergisi idaresi adlarının çevirileri

> Tablo numarası 327. SQL adı: Business Central'da `[ŞİRKET ADI$Tax Jurisdiction Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tax Jurisdiction Translation]`.

**Birincil anahtar:** `Tax Jurisdiction Code`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Tax Jurisdiction Code` | Code | 10 | Vergi idaresi kodu | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](#tax-jurisdiction) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Tax Setup

Satış vergisi kurulumu (tek satır)

> Tablo numarası 326. SQL adı: Business Central'da `[ŞİRKET ADI$Tax Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Tax Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Auto. Create Tax Details` | Boolean |  | Vergi ayrıntılarını kendiliğinden oluştur | 2 |
| `Non-Taxable Tax Group Code` | Code | 20 | Vergiye tabi olmayan grup kodu | 3 |
| `Tax Account (Sales)` | Code | 20 | Satış vergisi hesabı | 6 |
| `Tax Account (Purchases)` | Code | 20 | Alış vergisi hesabı | 7 |
| `Unreal. Tax Acc. (Sales)` | Code | 20 | Gerçekleşmemiş satış vergisi hesabı | 8 |
| `Unreal. Tax Acc. (Purchases)` | Code | 20 | Gerçekleşmemiş alış vergisi hesabı | 9 |
| `Reverse Charge (Purchases)` | Code | 20 | Alışta sorumlu sıfatıyla vergi hesabı | 10 |
| `Unreal. Rev. Charge (Purch.)` | Code | 20 | Alışta gerçekleşmemiş sorumlu sıfatıyla vergi hesabı | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Non-Taxable Tax Group Code` | [`Tax Group`](#tax-group) | Code ile eşleşir |
| `Tax Account (Sales)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Tax Account (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Unreal. Tax Acc. (Sales)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Unreal. Tax Acc. (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Reverse Charge (Purchases)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Unreal. Rev. Charge (Purch.)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
