# KDV ve Vergi Modülü

[← Ana sayfa](../README.md) · 23 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`VAT Entry`](#vat-entry) | KDV hareketleri | 75 |
| [`G/L Entry - VAT Entry Link`](#gl-entry---vat-entry-link) | Muhasebe kaydı ile KDV hareketinin bağı | 2 |
| [`VAT Posting Setup`](#vat-posting-setup) | KDV kayıt kurulumu: iş ve ürün grubuna göre oran ve hesaplar | 24 |
| [`VAT Business Posting Group`](#vat-business-posting-group) | KDV iş muhasebe grupları | 3 |
| [`VAT Product Posting Group`](#vat-product-posting-group) | KDV ürün muhasebe grupları | 3 |
| [`VAT Clause`](#vat-clause) | Faturaya yazılan KDV açıklama maddeleri | 4 |
| [`VAT Clause Translation`](#vat-clause-translation) | KDV açıklama maddelerinin çevirileri | 4 |
| [`VAT Setup`](#vat-setup) | KDV kurulumu (tek satır) | 12 |
| [`VAT Statement Template`](#vat-statement-template) | KDV beyanı şablonları | 6 |
| [`VAT Statement Name`](#vat-statement-name) | KDV beyanı adları | 4 |
| [`VAT Statement Line`](#vat-statement-line) | KDV beyanı satır tanımları | 20 |
| [`VAT Report Header`](#vat-report-header) | KDV raporu başlıkları | 22 |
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
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Closed by Entry No.` | [`VAT Entry`](#vat-entry) | Entry No. ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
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

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Description 2` | Text | 250 | Açıklamanın devamı | 3 |
| `Last Modified DateTime` | DateTime |  | Son değişiklik tarihi ve saati | 10 |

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

**Birincil anahtar:** `VAT Report Config. Code`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `VAT Report Config. Code` | Enum |  | KDV raporu yapılandırma kodu (0 AB satış listesi, 1 KDV beyannamesi, 2 Intrastat raporu) | 2 |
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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Statement Template Name` | [`VAT Statement Template`](#vat-statement-template) | Name ile eşleşir |
| `Statement Name` | [`VAT Statement Name`](#vat-statement-name) | Name ile eşleşir; Statement Template Name = Statement Template Name |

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
| `Details Status` | Enum |  | Ayrıntı durumu | 18 |
| `Template` | Code | 20 | Şablon | 19 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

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
