# Duran Varlık Modülü

[← Ana sayfa](../README.md) · 37 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Fixed Asset`](#fixed-asset) | Duran varlık (demirbaş) kartı | 46 |
| [`FA Ledger Entry`](#fa-ledger-entry) | Duran varlık hareketleri | 90 |
| [`FA Depreciation Book`](#fa-depreciation-book) | Duran varlığın amortisman defteri ayarları ve değerleri | 71 |
| [`Depreciation Book`](#depreciation-book) | Amortisman defterleri (vergi, yönetim vb.) | 50 |
| [`FA Posting Group`](#fa-posting-group) | Duran varlık muhasebe grupları | 49 |
| [`FA Journal Line`](#fa-journal-line) | Muhasebeye yansımayan duran varlık günlüğü satırları | 45 |
| [`FA Journal Batch`](#fa-journal-batch) | Duran varlık günlüğü grupları | 8 |
| [`FA Journal Template`](#fa-journal-template) | Duran varlık günlüğü şablonları | 17 |
| [`FA Register`](#fa-register) | Duran varlık kayıt defteri | 11 |
| [`FA Class`](#fa-class) | Duran varlık sınıfları | 2 |
| [`FA Subclass`](#fa-subclass) | Duran varlık alt sınıfları | 4 |
| [`FA Location`](#fa-location) | Duran varlık konumları | 2 |
| [`FA Setup`](#fa-setup) | Duran varlık kurulumu (tek satır) | 11 |
| [`FA Allocation`](#fa-allocation) | Duran varlık tutarlarının hesaplara dağıtımı | 10 |
| [`FA Posting Type Setup`](#fa-posting-type-setup) | Kayıt türlerinin amortisman ayarları | 10 |
| [`FA Reclass. Journal Line`](#fa-reclass-journal-line) | Duran varlık yeniden sınıflama günlüğü satırları | 25 |
| [`Depreciation Table Header`](#depreciation-table-header) | Kullanıcı tanımlı amortisman tablosu başlıkları | 4 |
| [`Depreciation Table Line`](#depreciation-table-line) | Kullanıcı tanımlı amortisman tablosu satırları | 4 |
| [`Main Asset Component`](#main-asset-component) | Ana varlığın bileşenleri | 3 |
| [`Maintenance`](#maintenance) | Bakım kodları | 2 |
| [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Bakım hareketleri | 59 |
| [`Maintenance Registration`](#maintenance-registration) | Bakım kayıtları | 8 |
| [`Insurance`](#insurance) | Sigorta poliçeleri | 22 |
| [`Insurance Type`](#insurance-type) | Sigorta türleri | 2 |
| [`Ins. Coverage Ledger Entry`](#ins-coverage-ledger-entry) | Sigorta teminatı hareketleri | 25 |
| [`Insurance Journal Line`](#insurance-journal-line) | Kaydedilmemiş sigorta günlüğü satırları | 20 |
| [`Insurance Register`](#insurance-register) | Sigorta kayıt defteri | 8 |
| [`FA Journal Setup`](#fa-journal-setup) | Amortisman defterine göre kullanılacak günlükler | 8 |
| [`FA Posting Type`](#fa-posting-type) | Duran varlık kayıt türlerinin adları | 5 |
| [`FA Date Type`](#fa-date-type) | Duran varlık tarih türlerinin adları | 5 |
| [`FA Matrix Posting Type`](#fa-matrix-posting-type) | Duran varlık matrisindeki kayıt türleri | 2 |
| [`FA Reclass. Journal Batch`](#fa-reclass-journal-batch) | Duran varlık yeniden sınıflama günlüğü grupları | 4 |
| [`FA Reclass. Journal Template`](#fa-reclass-journal-template) | Duran varlık yeniden sınıflama günlüğü şablonları | 5 |
| [`Insurance Journal Batch`](#insurance-journal-batch) | Sigorta günlüğü grupları | 7 |
| [`Insurance Journal Template`](#insurance-journal-template) | Sigorta günlüğü şablonları | 14 |
| [`Adv. Bonus Depreciation Setup`](#adv-bonus-depreciation-setup) | Varlık alt sınıfına göre ek (bonus) amortisman ayarları | 4 |
| [`Total Value Insured`](#total-value-insured) | Duran varlığın poliçe bazında sigortalanan değeri | 4 |

## Fixed Asset

Duran varlık (demirbaş) kartı

> Tablo numarası 5600. SQL adı: Business Central'da `[ŞİRKET ADI$Fixed Asset$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fixed Asset]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Duran varlık numarası | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Search Description` | Code | 100 | Arama açıklaması | 3 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |
| `FA Class Code` | Code | 10 | Duran varlık sınıfı kodu | 5 |
| `FA Subclass Code` | Code | 10 | Duran varlık alt sınıfı kodu | 6 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 7 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 8 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 9 |
| `FA Location Code` | Code | 10 | Duran varlık konumu kodu | 10 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 11 |
| `Main Asset/Component` | Enum |  | Ana varlık mı, bileşen mi (0 boş, 1 Ana varlık, 2 Bileşen) | 12 |
| `Component of Main Asset` | Code | 20 | Bağlı olduğu ana varlık | 13 |
| `Budgeted Asset` | Boolean |  | Bütçelenen varlık | 14 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 15 |
| `Responsible Employee` | Code | 20 | Sorumlu çalışan | 16 |
| `Serial No.` | Text | 50 | Seri numarası | 17 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 18 |
| `Insured` | Boolean |  | Sigortalı; FlowField, SQL'de yok, kaynağı Ins. Coverage Ledger Entry | 19 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 20 |
| `Blocked` | Boolean |  | Bloke | 21 |
| `Maintenance Vendor No.` | Code | 20 | Bakımı yapan satıcı numarası | 23 |
| `Under Maintenance` | Boolean |  | Bakımda | 24 |
| `Next Service Date` | Date |  | Sonraki bakım tarihi | 25 |
| `Inactive` | Boolean |  | Etkin değil | 26 |
| `FA Posting Date Filter` | Date |  | Duran varlık kayıt tarihi süzgeci; FlowFilter, SQL'de yok | 27 |
| `No. Series` | Code | 20 | Numara serisi | 28 |
| `FA Posting Group` | Code | 20 | Duran varlık muhasebe grubu | 29 |
| `Acquired` | Boolean |  | Edinildi; FlowField, SQL'de yok, kaynağı FA Depreciation Book | 30 |
| `Image` | Media |  | Resim (medya) | 140 |
| `FA Location Id` | Guid |  | Duran varlık konumu kaydının SystemId değeri | 9001 |
| `Responsible Employee Id` | Guid |  | Sorumlu çalışan kaydının SystemId değeri | 9002 |
| `Default Sust. Account` | Code | 20 | Varsayılan sürdürülebilirlik hesabı; Sustainability eklentisi | 6210 |
| `Default CO2 Emission` | Decimal |  | Varsayılan CO2 emisyonu; Sustainability eklentisi | 6211 |
| `Default CH4 Emission` | Decimal |  | Varsayılan CH4 emisyonu; Sustainability eklentisi | 6212 |
| `Default N2O Emission` | Decimal |  | Varsayılan N2O emisyonu; Sustainability eklentisi | 6213 |
| `Exclude from Intrastat Report` | Boolean |  | Intrastat bildirimi dışında tut; Intrastat Core eklentisi | 4810 |
| `Tariff No.` | Code | 20 | Gümrük tarife numarası; Intrastat Core eklentisi | 4811 |
| `Country/Region of Origin Code` | Code | 10 | Menşe ülke/bölge kodu; Intrastat Core eklentisi | 4812 |
| `Gross Weight` | Decimal |  | Brüt ağırlık; Intrastat Core eklentisi | 4813 |
| `Net Weight` | Decimal |  | Net ağırlık; Intrastat Core eklentisi | 4814 |
| `Supplementary Unit of Measure` | Code | 10 | Tamamlayıcı ölçü birimi (Intrastat); Intrastat Core eklentisi | 4815 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Excise Tax Type` | Code | 20 | Özel tüketim vergisi türü; Excise Taxes eklentisi | 7412 |
| `Quantity for Excise Tax` | Decimal |  | Vergiye esas miktar; Excise Taxes eklentisi | 7413 |
| `Excise Unit of Measure Code` | Code | 10 | Vergiye esas ölçü birimi; Excise Taxes eklentisi | 7414 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FA Class Code` | [`FA Class`](#fa-class) | Code ile eşleşir |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `FA Location Code` | [`FA Location`](#fa-location) | Code ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Component of Main Asset` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `Responsible Employee` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Maintenance Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Code ile eşleşir |
| `FA Location Id` | [`FA Location`](#fa-location) | SystemId ile eşleşir |
| `Responsible Employee Id` | [`Employee`](14-insan-kaynaklari.md#employee) | SystemId ile eşleşir |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Tariff No.` | [`Tariff Number`](08-stok.md#tariff-number) | No. ile eşleşir |
| `Country/Region of Origin Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Supplementary Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Code ile eşleşir |
| `Excise Tax Type` | [`Excise Tax Type`](29-diger-eklentiler.md#excise-tax-type) | Code ile eşleşir |
| `Excise Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## FA Ledger Entry

Duran varlık hareketleri

> Tablo numarası 5601. SQL adı: Business Central'da `[ŞİRKET ADI$FA Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Ledger Entry]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Excise Taxes `$a7bd3b4e-5469-4185-88b5-06745dd4c153`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 2 |
| `FA No.` | Code | 20 | Duran varlık numarası | 3 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 6 |
| `Document Date` | Date |  | Belge tarihi | 7 |
| `Document No.` | Code | 20 | Belge numarası | 8 |
| `External Document No.` | Code | 35 | Dış belge numarası | 9 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 11 |
| `FA Posting Category` | Enum |  | Duran varlık kayıt kategorisi (0 boş, 1 Elden çıkarma, 2 Elden çıkarma karşı kaydı) | 12 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 Edinme maliyeti, 1 Amortisman, 2 Değer düşüklüğü, 3 Değer artışı, 4 Özel 1, 5 Özel 2, 6 Elden çıkarma geliri, 7 Hurda değeri, 8 Kâr/zarar, 9 Elden çıkarmada defter değeri, 11 Ek amortisman, 14 İstisnai amortisman) | 13 |
| `Amount` | Decimal |  | Tutar | 14 |
| `Debit Amount` | Decimal |  | Borç tutarı | 15 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 16 |
| `Reclassification Entry` | Boolean |  | Yeniden sınıflama kaydı | 17 |
| `Part of Book Value` | Boolean |  | Defter değerine dahil | 18 |
| `Part of Depreciable Basis` | Boolean |  | Amortisman matrahına dahil | 19 |
| `Disposal Calculation Method` | Option |  | Elden çıkarma hesaplama yöntemi (0 boş, 1 Net, 2 Brüt) | 20 |
| `Disposal Entry No.` | Integer |  | Elden çıkarma sırası | 21 |
| `No. of Depreciation Days` | Integer |  | Amortisman gün sayısı | 22 |
| `Quantity` | Decimal |  | Miktar | 23 |
| `FA No./Budgeted FA No.` | Code | 20 | Duran varlık numarası veya bütçelenen varlık numarası | 24 |
| `FA Subclass Code` | Code | 10 | Duran varlık alt sınıfı kodu | 25 |
| `FA Location Code` | Code | 10 | Duran varlık konumu kodu | 26 |
| `FA Posting Group` | Code | 20 | Duran varlık muhasebe grubu | 27 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 28 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 29 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 30 |
| `User ID` | Code | 50 | Kullanıcı | 32 |
| `Depreciation Method` | Enum |  | Amortisman yöntemi (0 Doğrusal, 1 Azalan bakiyeler 1, 2 Azalan bakiyeler 2, 3 Azalan 1/doğrusal, 4 Azalan 2/doğrusal, 5 Kullanıcı tanımlı, 6 Elle) | 33 |
| `Depreciation Starting Date` | Date |  | Amortisman başlangıç tarihi | 34 |
| `Straight-Line %` | Decimal |  | Doğrusal amortisman oranı (%) | 35 |
| `No. of Depreciation Years` | Decimal |  | Amortisman süresi (yıl) | 36 |
| `Fixed Depr. Amount` | Decimal |  | Sabit amortisman tutarı | 37 |
| `Declining-Balance %` | Decimal |  | Azalan bakiyeler oranı (%) | 38 |
| `Depreciation Table Code` | Code | 10 | Amortisman tablosu kodu | 39 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 40 |
| `Source Code` | Code | 10 | Kaynak kodu | 41 |
| `Reason Code` | Code | 10 | Neden kodu | 42 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 43 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 44 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 45 |
| `VAT Amount` | Decimal |  | KDV tutarı | 46 |
| `Gen. Posting Type` | Enum |  | Genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 47 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 48 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 49 |
| `FA Class Code` | Code | 10 | Duran varlık sınıfı kodu | 50 |
| `FA Exchange Rate` | Decimal |  | Duran varlık kuru | 51 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 52 |
| `Result on Disposal` | Option |  | Elden çıkarma sonucu (0 boş, 1 Kâr, 2 Zarar) | 53 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 54 |
| `Index Entry` | Boolean |  | Endeksleme kaydı | 55 |
| `Canceled from FA No.` | Code | 20 | İptal edildiği duran varlık numarası | 56 |
| `Depreciation Ending Date` | Date |  | Amortisman bitiş tarihi | 57 |
| `Use FA Ledger Check` | Boolean |  | Duran varlık hareket denetimini kullan | 58 |
| `Automatic Entry` | Boolean |  | Otomatik kayıt | 59 |
| `Depr. Starting Date (Custom 1)` | Date |  | Amortisman başlangıcı (özel 1) | 60 |
| `Depr. Ending Date (Custom 1)` | Date |  | Amortisman bitişi (özel 1) | 61 |
| `Accum. Depr. % (Custom 1)` | Decimal |  | Birikmiş amortisman oranı (özel 1) | 62 |
| `Depr. % this year (Custom 1)` | Decimal |  | Bu yılın amortisman oranı (özel 1) | 63 |
| `Property Class (Custom 1)` | Option |  | Varlık sınıfı (0 boş, 1 Taşınır, 2 Taşınmaz) | 64 |
| `No. Series` | Code | 20 | Numara serisi | 65 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 66 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 67 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 68 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 69 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 70 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 71 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 72 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 73 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 74 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Derogatory Excluded` | Boolean |  | İstisnai (derogatory) amortisman dışı | 5865 |
| `Derogatory Source Entry No.` | Integer |  | İstisnai amortismanın kaynak kaydı | 5866 |
| `Legacy Derogatory Ambiguous` | Boolean |  | Eski istisnai kayıt belirsiz | 5867 |
| `Non-Ded. VAT FA Cost` | Boolean |  | Duran varlık maliyetine eklenen indirilemeyen KDV | 6210 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6214 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6215 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6216 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6217 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6219 |
| `Excise Tax Posted` | Boolean |  | Özel tüketim vergisi kaydedildi; Excise Taxes eklentisi | 7412 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |
| `FA No./Budgeted FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Code ile eşleşir |
| `FA Location Code` | [`FA Location`](#fa-location) | Code ile eşleşir |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Depreciation Table Code` | [`Depreciation Table Header`](#depreciation-table-header) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `FA Class Code` | [`FA Class`](#fa-class) | Code ile eşleşir |
| `Canceled from FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Reversed by Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Entry No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Derogatory Source Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Entry No. ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |

## FA Depreciation Book

Duran varlığın amortisman defteri ayarları ve değerleri

> Tablo numarası 5612. SQL adı: Business Central'da `[ŞİRKET ADI$FA Depreciation Book$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Depreciation Book]`.

> Edinme maliyeti, amortisman ve defter değeri FlowField'dır, `FA Ledger Entry` tablosundan hesaplanır.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `FA No.`, `Depreciation Book Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `FA No.` | Code | 20 | Duran varlık numarası | 1 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 2 |
| `Depreciation Method` | Enum |  | Amortisman yöntemi (0 Doğrusal, 1 Azalan bakiyeler 1, 2 Azalan bakiyeler 2, 3 Azalan 1/doğrusal, 4 Azalan 2/doğrusal, 5 Kullanıcı tanımlı, 6 Elle) | 3 |
| `Depreciation Starting Date` | Date |  | Amortisman başlangıç tarihi | 4 |
| `Straight-Line %` | Decimal |  | Doğrusal amortisman oranı (%) | 5 |
| `No. of Depreciation Years` | Decimal |  | Amortisman süresi (yıl) | 6 |
| `No. of Depreciation Months` | Decimal |  | Amortisman süresi (ay) | 7 |
| `Fixed Depr. Amount` | Decimal |  | Sabit amortisman tutarı | 8 |
| `Declining-Balance %` | Decimal |  | Azalan bakiyeler oranı (%) | 9 |
| `Depreciation Table Code` | Code | 10 | Amortisman tablosu kodu | 10 |
| `Final Rounding Amount` | Decimal |  | Son yuvarlama tutarı | 11 |
| `Ending Book Value` | Decimal |  | Dönem sonu defter değeri | 12 |
| `FA Posting Group` | Code | 20 | Duran varlık muhasebe grubu | 13 |
| `Depreciation Ending Date` | Date |  | Amortisman bitiş tarihi | 14 |
| `Acquisition Cost` | Decimal |  | Edinme maliyeti; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 15 |
| `Depreciation` | Decimal |  | Amortisman; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 16 |
| `Book Value` | Decimal |  | Net defter değeri; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 17 |
| `Proceeds on Disposal` | Decimal |  | Elden çıkarma geliri; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 18 |
| `Gain/Loss` | Decimal |  | Kâr/zarar; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 19 |
| `Write-Down` | Decimal |  | Değer düşüklüğü; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 20 |
| `Appreciation` | Decimal |  | Değer artışı; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 21 |
| `Custom 1` | Decimal |  | Özel tutar 1; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 22 |
| `Custom 2` | Decimal |  | Özel tutar 2; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 23 |
| `Depreciable Basis` | Decimal |  | Amortisman matrahı; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 24 |
| `Salvage Value` | Decimal |  | Hurda değeri; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 25 |
| `Book Value on Disposal` | Decimal |  | Elden çıkarmada defter değeri; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 26 |
| `Maintenance` | Decimal |  | Bakım; FlowField, SQL'de yok, kaynağı Maintenance Ledger Entry | 27 |
| `Maintenance Code Filter` | Code | 10 | Bakım kodu süzgeci; FlowFilter, SQL'de yok | 28 |
| `FA Posting Date Filter` | Date |  | Duran varlık kayıt tarihi süzgeci; FlowFilter, SQL'de yok | 29 |
| `Acquisition Date` | Date |  | Edinme tarihi | 30 |
| `G/L Acquisition Date` | Date |  | Muhasebedeki edinme tarihi | 31 |
| `Disposal Date` | Date |  | Elden çıkarma tarihi | 32 |
| `Last Acquisition Cost Date` | Date |  | Son edinme maliyeti tarihi | 33 |
| `Last Depreciation Date` | Date |  | Son amortisman tarihi | 34 |
| `Last Write-Down Date` | Date |  | Son değer düşüklüğü tarihi | 35 |
| `Last Appreciation Date` | Date |  | Son değer artışı tarihi | 36 |
| `Last Custom 1 Date` | Date |  | Son özel 1 tarihi | 37 |
| `Last Custom 2 Date` | Date |  | Son özel 2 tarihi | 38 |
| `Last Salvage Value Date` | Date |  | Son hurda değeri tarihi | 39 |
| `FA Exchange Rate` | Decimal |  | Duran varlık kuru | 40 |
| `Fixed Depr. Amount below Zero` | Decimal |  | Defter değeri sıfırın altındayken sabit amortisman | 41 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 42 |
| `First User-Defined Depr. Date` | Date |  | Kullanıcı tanımlı ilk amortisman tarihi | 43 |
| `Use FA Ledger Check` | Boolean |  | Duran varlık hareket denetimini kullan | 44 |
| `Last Maintenance Date` | Date |  | Son bakım tarihi | 45 |
| `Depr. below Zero %` | Decimal |  | Sıfırın altında amortisman oranı (%) | 46 |
| `Projected Disposal Date` | Date |  | Öngörülen elden çıkarma tarihi | 47 |
| `Projected Proceeds on Disposal` | Decimal |  | Öngörülen elden çıkarma geliri | 48 |
| `Depr. Starting Date (Custom 1)` | Date |  | Amortisman başlangıcı (özel 1) | 50 |
| `Depr. Ending Date (Custom 1)` | Date |  | Amortisman bitişi (özel 1) | 51 |
| `Accum. Depr. % (Custom 1)` | Decimal |  | Birikmiş amortisman oranı (özel 1) | 52 |
| `Depr. This Year % (Custom 1)` | Decimal |  | Bu yılın amortisman oranı (özel 1) | 53 |
| `Property Class (Custom 1)` | Option |  | Varlık sınıfı (0 boş, 1 Taşınır, 2 Taşınmaz) | 54 |
| `Description` | Text | 100 | Açıklama | 55 |
| `Main Asset/Component` | Enum |  | Ana varlık mı, bileşen mi (0 boş, 1 Ana varlık, 2 Bileşen) | 56 |
| `Component of Main Asset` | Code | 20 | Bağlı olduğu ana varlık | 57 |
| `FA Add.-Currency Factor` | Decimal |  | Duran varlık için ek para birimi çarpanı | 58 |
| `Use Half-Year Convention` | Boolean |  | Yarım yıl kuralını kullan | 59 |
| `Use DB% First Fiscal Year` | Boolean |  | İlk mali yılda azalan bakiyeler oranını kullan | 60 |
| `Temp. Ending Date` | Date |  | Geçici bitiş tarihi | 61 |
| `Temp. Fixed Depr. Amount` | Decimal |  | Geçici sabit amortisman tutarı | 62 |
| `Ignore Def. Ending Book Value` | Boolean |  | Varsayılan dönem sonu değerini yok say | 63 |
| `Use Bonus Depreciation` | Boolean |  | Ek (bonus) amortisman kullan | 64 |
| `Bonus Depr. Applied Amount` | Decimal |  | Uygulanan ek amortisman tutarı; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 65 |
| `Bonus Depreciation %` | Decimal |  | Ek amortisman oranı (%) | 66 |
| `Default FA Depreciation Book` | Boolean |  | Varsayılan amortisman defteri | 70 |
| `Derogatory Amount` | Decimal |  | İstisnai amortisman tutarı; FlowField, SQL'de yok, kaynağı FA Ledger Entry | 5865 |
| `Last Derogatory` | Date |  | Son istisnai amortisman tarihi | 5866 |
| `Acquisition Total CO2e` | Decimal |  | Edinmenin toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı FA Ledger Entry; Sustainability eklentisi | 6214 |
| `Book Total CO2e` | Decimal |  | Defterdeki toplam CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı FA Ledger Entry; Sustainability eklentisi | 6215 |
| `Proceeds on Disposal CO2e` | Decimal |  | Elden çıkarmanın CO2 eşdeğeri; FlowField, SQL'de yok, kaynağı FA Ledger Entry; Sustainability eklentisi | 6216 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |
| `Depreciation Table Code` | [`Depreciation Table Header`](#depreciation-table-header) | Code ile eşleşir |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Code ile eşleşir |
| `Component of Main Asset` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |

## Depreciation Book

Amortisman defterleri (vergi, yönetim vb.)

> Tablo numarası 5611. SQL adı: Business Central'da `[ŞİRKET ADI$Depreciation Book$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Depreciation Book]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `G/L Integration - Acq. Cost` | Boolean |  | Muhasebeyle bütünleşme: edinme maliyeti | 3 |
| `G/L Integration - Depreciation` | Boolean |  | Muhasebeyle bütünleşme: amortisman | 4 |
| `G/L Integration - Write-Down` | Boolean |  | Muhasebeyle bütünleşme: değer düşüklüğü | 5 |
| `G/L Integration - Appreciation` | Boolean |  | Muhasebeyle bütünleşme: değer artışı | 6 |
| `G/L Integration - Custom 1` | Boolean |  | Muhasebeyle bütünleşme: özel 1 | 7 |
| `G/L Integration - Custom 2` | Boolean |  | Muhasebeyle bütünleşme: özel 2 | 8 |
| `G/L Integration - Disposal` | Boolean |  | Muhasebeyle bütünleşme: elden çıkarma | 9 |
| `G/L Integration - Maintenance` | Boolean |  | Muhasebeyle bütünleşme: bakım | 10 |
| `Disposal Calculation Method` | Option |  | Elden çıkarma hesaplama yöntemi (0 Net, 1 Brüt) | 11 |
| `Use Custom 1 Depreciation` | Boolean |  | Özel 1 amortismanı kullan | 12 |
| `Allow Depr. below Zero` | Boolean |  | Sıfırın altında amortismana izin ver | 13 |
| `Use FA Exch. Rate in Duplic.` | Boolean |  | Kopyalamada duran varlık kurunu kullan | 14 |
| `Part of Duplication List` | Boolean |  | Kopyalama listesinde | 15 |
| `G/L Integration - Bonus Depr.` | Boolean |  | Muhasebeyle bütünleşme: ek amortisman | 16 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 17 |
| `Allow Indexation` | Boolean |  | Endekslemeye izin ver | 18 |
| `Use Same FA+G/L Posting Dates` | Boolean |  | Duran varlık ve muhasebe kayıt tarihleri aynı olsun | 19 |
| `Default Exchange Rate` | Decimal |  | Varsayılan kur | 20 |
| `Use FA Ledger Check` | Boolean |  | Duran varlık hareket denetimini kullan | 23 |
| `Use Rounding in Periodic Depr.` | Boolean |  | Dönemsel amortismanda yuvarla | 24 |
| `New Fiscal Year Starting Date` | Date |  | Yeni mali yıl başlangıcı | 25 |
| `No. of Days in Fiscal Year` | Integer |  | Mali yıldaki gün sayısı | 26 |
| `Allow Changes in Depr. Fields` | Boolean |  | Amortisman alanlarının değişmesine izin ver | 27 |
| `Default Final Rounding Amount` | Decimal |  | Varsayılan son yuvarlama tutarı | 28 |
| `Default Ending Book Value` | Decimal |  | Varsayılan dönem sonu değeri | 29 |
| `Periodic Depr. Date Calc.` | Option |  | Dönemsel amortisman tarihi hesabı (0 Son kayıt, 1 Son amortisman kaydı) | 32 |
| `Mark Errors as Corrections` | Boolean |  | Hataları düzeltme olarak işaretle | 33 |
| `Add-Curr Exch Rate - Acq. Cost` | Boolean |  | Ek para birimi kuru: edinme maliyeti | 34 |
| `Add.-Curr. Exch. Rate - Depr.` | Boolean |  | Ek para birimi kuru: amortisman | 35 |
| `Add-Curr Exch Rate -Write-Down` | Boolean |  | Ek para birimi kuru: değer düşüklüğü | 36 |
| `Add-Curr. Exch. Rate - Apprec.` | Boolean |  | Ek para birimi kuru: değer artışı | 37 |
| `Add-Curr. Exch Rate - Custom 1` | Boolean |  | Ek para birimi kuru: özel 1 | 38 |
| `Add-Curr. Exch Rate - Custom 2` | Boolean |  | Ek para birimi kuru: özel 2 | 39 |
| `Add.-Curr. Exch. Rate - Disp.` | Boolean |  | Ek para birimi kuru: elden çıkarma | 40 |
| `Add.-Curr. Exch. Rate - Maint.` | Boolean |  | Ek para birimi kuru: bakım | 41 |
| `Use Default Dimension` | Boolean |  | Varsayılan boyutu kullan | 42 |
| `Subtract Disc. in Purch. Inv.` | Boolean |  | Alış faturasında iskontoyu düş | 43 |
| `Allow Correction of Disposal` | Boolean |  | Elden çıkarmanın düzeltilmesine izin ver | 44 |
| `Allow more than 360/365 Days` | Boolean |  | 360/365 günden fazlasına izin ver | 45 |
| `VAT on Net Disposal Entries` | Boolean |  | Net elden çıkarma kayıtlarında KDV | 46 |
| `Allow Acq. Cost below Zero` | Boolean |  | Edinme maliyetinin sıfırın altına inmesine izin ver | 47 |
| `Allow Identical Document No.` | Boolean |  | Aynı belge numarasına izin ver | 48 |
| `Fiscal Year 365 Days` | Boolean |  | Mali yıl 365 gün | 49 |
| `Use Bonus Depreciation` | Boolean |  | Ek (bonus) amortisman kullan | 50 |
| `Derogatory Calc.` | Code | 10 | İstisnai amortismanın hesaplandığı defter | 5865 |
| `Derogatory Book Code` | Code | 10 | İstisnai amortisman defteri kodu; FlowField, SQL'de yok, kaynağı Depreciation Book | 5866 |
| `Integration G/L - Derogatory` | Boolean |  | Muhasebeyle bütünleşme: istisnai amortisman | 5867 |
| `Use Accounting Period` | Boolean |  | Muhasebe dönemini kullan | 10500 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Derogatory Calc.` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |

## FA Posting Group

Duran varlık muhasebe grupları

> Tablo numarası 5606. SQL adı: Business Central'da `[ŞİRKET ADI$FA Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Acquisition Cost Account` | Code | 20 | Edinme maliyeti hesabı | 2 |
| `Accum. Depreciation Account` | Code | 20 | Birikmiş amortisman hesabı | 3 |
| `Write-Down Account` | Code | 20 | Değer düşüklüğü hesabı | 4 |
| `Appreciation Account` | Code | 20 | Değer artışı hesabı | 5 |
| `Custom 1 Account` | Code | 20 | Özel 1 hesabı | 6 |
| `Custom 2 Account` | Code | 20 | Özel 2 hesabı | 7 |
| `Acq. Cost Acc. on Disposal` | Code | 20 | Elden çıkarmada edinme maliyeti hesabı | 8 |
| `Accum. Depr. Acc. on Disposal` | Code | 20 | Elden çıkarmada birikmiş amortisman hesabı | 9 |
| `Write-Down Acc. on Disposal` | Code | 20 | Elden çıkarmada değer düşüklüğü hesabı | 10 |
| `Appreciation Acc. on Disposal` | Code | 20 | Elden çıkarmada değer artışı hesabı | 11 |
| `Custom 1 Account on Disposal` | Code | 20 | Elden çıkarmada özel 1 hesabı | 12 |
| `Custom 2 Account on Disposal` | Code | 20 | Elden çıkarmada özel 2 hesabı | 13 |
| `Gains Acc. on Disposal` | Code | 20 | Elden çıkarma kârı hesabı | 14 |
| `Losses Acc. on Disposal` | Code | 20 | Elden çıkarma zararı hesabı | 15 |
| `Book Val. Acc. on Disp. (Gain)` | Code | 20 | Kârlı elden çıkarmada defter değeri hesabı | 16 |
| `Sales Acc. on Disp. (Gain)` | Code | 20 | Kârlı elden çıkarmada satış hesabı | 17 |
| `Write-Down Bal. Acc. on Disp.` | Code | 20 | Elden çıkarmada değer düşüklüğü karşı hesabı | 18 |
| `Apprec. Bal. Acc. on Disp.` | Code | 20 | Elden çıkarmada değer artışı karşı hesabı | 19 |
| `Custom 1 Bal. Acc. on Disposal` | Code | 20 | Elden çıkarmada özel 1 karşı hesabı | 20 |
| `Custom 2 Bal. Acc. on Disposal` | Code | 20 | Elden çıkarmada özel 2 karşı hesabı | 21 |
| `Maintenance Expense Account` | Code | 20 | Bakım gideri hesabı | 22 |
| `Maintenance Bal. Acc.` | Code | 20 | Bakım karşı hesabı | 23 |
| `Acquisition Cost Bal. Acc.` | Code | 20 | Edinme maliyeti karşı hesabı | 24 |
| `Depreciation Expense Acc.` | Code | 20 | Amortisman gideri hesabı | 25 |
| `Write-Down Expense Acc.` | Code | 20 | Değer düşüklüğü gideri hesabı | 26 |
| `Appreciation Bal. Account` | Code | 20 | Değer artışı karşı hesabı | 27 |
| `Custom 1 Expense Acc.` | Code | 20 | Özel 1 gider hesabı | 28 |
| `Custom 2 Expense Acc.` | Code | 20 | Özel 2 gider hesabı | 29 |
| `Sales Bal. Acc.` | Code | 20 | Satış karşı hesabı | 30 |
| `Allocated Acquisition Cost %` | Decimal |  | Dağıtılan edinme maliyeti (%); FlowField, SQL'de yok, kaynağı FA Allocation | 31 |
| `Allocated Depreciation %` | Decimal |  | Dağıtılan amortisman (%); FlowField, SQL'de yok, kaynağı FA Allocation | 32 |
| `Allocated Write-Down %` | Decimal |  | Dağıtılan değer düşüklüğü (%); FlowField, SQL'de yok, kaynağı FA Allocation | 33 |
| `Allocated Appreciation %` | Decimal |  | Dağıtılan değer artışı (%); FlowField, SQL'de yok, kaynağı FA Allocation | 34 |
| `Allocated Custom 1 %` | Decimal |  | Dağıtılan özel 1 tutarı (%); FlowField, SQL'de yok, kaynağı FA Allocation | 35 |
| `Allocated Custom 2 %` | Decimal |  | Dağıtılan özel 2 tutarı (%); FlowField, SQL'de yok, kaynağı FA Allocation | 36 |
| `Allocated Sales Price %` | Decimal |  | Dağıtılan satış fiyatı (%); FlowField, SQL'de yok, kaynağı FA Allocation | 37 |
| `Allocated Maintenance %` | Decimal |  | Dağıtılan bakım (%); FlowField, SQL'de yok, kaynağı FA Allocation | 38 |
| `Allocated Gain %` | Decimal |  | Dağıtılan kâr (%); FlowField, SQL'de yok, kaynağı FA Allocation | 39 |
| `Allocated Loss %` | Decimal |  | Dağıtılan zarar (%); FlowField, SQL'de yok, kaynağı FA Allocation | 40 |
| `Allocated Book Value % (Gain)` | Decimal |  | Kârlı çıkışta dağıtılan defter değeri (%); FlowField, SQL'de yok, kaynağı FA Allocation | 41 |
| `Allocated Book Value % (Loss)` | Decimal |  | Zararlı çıkışta dağıtılan defter değeri (%); FlowField, SQL'de yok, kaynağı FA Allocation | 42 |
| `Sales Acc. on Disp. (Loss)` | Code | 20 | Zararlı elden çıkarmada satış hesabı | 43 |
| `Book Val. Acc. on Disp. (Loss)` | Code | 20 | Zararlı elden çıkarmada defter değeri hesabı | 44 |
| `Derogatory Acc.` | Code | 20 | İstisnai amortisman hesabı | 5865 |
| `Derogatory Account (Decrease)` | Code | 20 | İstisnai amortisman azalış hesabı | 5866 |
| `Derog. Bal. Account (Decrease)` | Code | 20 | İstisnai amortisman azalış karşı hesabı | 5867 |
| `Derogatory Expense Acc.` | Code | 20 | İstisnai amortisman gider hesabı | 5868 |
| `Allocated Derogatory Pct.` | Decimal |  | Dağıtılan istisnai amortisman (%); FlowField, SQL'de yok, kaynağı FA Allocation | 5869 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Acquisition Cost Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Accum. Depreciation Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Write-Down Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Appreciation Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Custom 1 Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Custom 2 Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Acq. Cost Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Accum. Depr. Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Write-Down Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Appreciation Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Custom 1 Account on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Custom 2 Account on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Gains Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Losses Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Book Val. Acc. on Disp. (Gain)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Sales Acc. on Disp. (Gain)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Write-Down Bal. Acc. on Disp.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Apprec. Bal. Acc. on Disp.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Custom 1 Bal. Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Custom 2 Bal. Acc. on Disposal` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Maintenance Expense Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Maintenance Bal. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Acquisition Cost Bal. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Depreciation Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Write-Down Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Appreciation Bal. Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Custom 1 Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Custom 2 Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Sales Bal. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Sales Acc. on Disp. (Loss)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Book Val. Acc. on Disp. (Loss)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Derogatory Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Derogatory Account (Decrease)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Derog. Bal. Account (Decrease)` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Derogatory Expense Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## FA Journal Line

Muhasebeye yansımayan duran varlık günlüğü satırları

> Tablo numarası 5621. SQL adı: Business Central'da `[ŞİRKET ADI$FA Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Journal Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 4 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 Edinme maliyeti, 1 Amortisman, 2 Değer düşüklüğü, 3 Değer artışı, 4 Özel 1, 5 Özel 2, 6 Elden çıkarma, 7 Bakım, 8 Hurda değeri, 10 Ek amortisman, 12 İstisnai amortisman) | 5 |
| `FA No.` | Code | 20 | Duran varlık numarası | 6 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 7 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 8 |
| `Document Type` | Enum |  | Belge türü (0 boş, 2 Fatura, 3 Alacak dekontu) | 9 |
| `Document Date` | Date |  | Belge tarihi | 10 |
| `Document No.` | Code | 20 | Belge numarası | 11 |
| `External Document No.` | Code | 35 | Dış belge numarası | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `Amount` | Decimal |  | Tutar | 14 |
| `Debit Amount` | Decimal |  | Borç tutarı | 15 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 16 |
| `Salvage Value` | Decimal |  | Hurda değeri | 17 |
| `Quantity` | Decimal |  | Miktar | 18 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 19 |
| `No. of Depreciation Days` | Integer |  | Amortisman gün sayısı | 20 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 21 |
| `Depr. Acquisition Cost` | Boolean |  | Edinme maliyetine amortisman ayır | 22 |
| `FA Posting Group` | Code | 20 | Duran varlık muhasebe grubu | 24 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 26 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 27 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 28 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 30 |
| `Budgeted FA No.` | Code | 20 | Bütçelenen duran varlık numarası | 31 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 32 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 33 |
| `FA Reclassification Entry` | Boolean |  | Yeniden sınıflama kaydı | 34 |
| `FA Error Entry No.` | Integer |  | Hatalı duran varlık kaydının numarası | 35 |
| `Reason Code` | Code | 10 | Neden kodu | 36 |
| `Source Code` | Code | 10 | Kaynak kodu | 37 |
| `Recurring Method` | Option |  | Yineleme yöntemi (0 boş, 1 Sabit, 2 Değişken) | 38 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 39 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 41 |
| `Index Entry` | Boolean |  | Endeksleme kaydı | 42 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 43 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6211 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6212 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6213 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6215 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`FA Journal Template`](#fa-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`FA Journal Batch`](#fa-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Code ile eşleşir |
| `Maintenance Code` | [`Maintenance`](#maintenance) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Insurance No.` | [`Insurance`](#insurance) | No. ile eşleşir |
| `Budgeted FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |
| `FA Error Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Entry No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |

## FA Journal Batch

Duran varlık günlüğü grupları

> Tablo numarası 5620. SQL adı: Business Central'da `[ŞİRKET ADI$FA Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Journal Batch]`.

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
| `Recurring` | Boolean |  | Yinelenen; FlowField, SQL'de yok, kaynağı FA Journal Template | 22 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı FA Journal Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`FA Journal Template`](#fa-journal-template) | Name ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## FA Journal Template

Duran varlık günlüğü şablonları

> Tablo numarası 5619. SQL adı: Business Central'da `[ŞİRKET ADI$FA Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Journal Template]`.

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
| `Maint. Posting Report ID` | Integer |  | Bakım kayıt raporu numarası | 16 |
| `Maint. Posting Report Caption` | Text | 250 | Bakım kayıt raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 17 |
| `No. Series` | Code | 20 | Numara serisi | 18 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 19 |
| `Increment Batch Name` | Boolean |  | Grup adını artır | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## FA Register

Duran varlık kayıt defteri

> Tablo numarası 5617. SQL adı: Business Central'da `[ŞİRKET ADI$FA Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Register]`.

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
| `Journal Type` | Enum |  | Günlük türü (0 Genel muhasebe, 1 Duran varlık) | 8 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 9 |
| `From Maintenance Entry No.` | Integer |  | İlk bakım hareketi numarası | 10 |
| `To Maintenance Entry No.` | Integer |  | Son bakım hareketi numarası | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `From Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Entry No. ile eşleşir |
| `To Entry No.` | [`FA Ledger Entry`](#fa-ledger-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |
| `From Maintenance Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Entry No. ile eşleşir |
| `To Maintenance Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Entry No. ile eşleşir |

## FA Class

Duran varlık sınıfları

> Tablo numarası 5607. SQL adı: Business Central'da `[ŞİRKET ADI$FA Class$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Class]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |

## FA Subclass

Duran varlık alt sınıfları

> Tablo numarası 5608. SQL adı: Business Central'da `[ŞİRKET ADI$FA Subclass$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Subclass]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `FA Class Code` | Code | 10 | Duran varlık sınıfı kodu | 3 |
| `Default FA Posting Group` | Code | 20 | Varsayılan duran varlık muhasebe grubu | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FA Class Code` | [`FA Class`](#fa-class) | Code ile eşleşir |
| `Default FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Code ile eşleşir |

## FA Location

Duran varlık konumları

> Tablo numarası 5609. SQL adı: Business Central'da `[ŞİRKET ADI$FA Location$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Location]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |

## FA Setup

Duran varlık kurulumu (tek satır)

> Tablo numarası 5603. SQL adı: Business Central'da `[ŞİRKET ADI$FA Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Allow Posting to Main Assets` | Boolean |  | Ana varlıklara kayda izin ver | 3 |
| `Default Depr. Book` | Code | 10 | Varsayılan amortisman defteri | 4 |
| `Allow FA Posting From` | Date |  | Duran varlık kaydına izin verilen ilk tarih | 5 |
| `Allow FA Posting To` | Date |  | Duran varlık kaydına izin verilen son tarih | 6 |
| `Insurance Depr. Book` | Code | 10 | Sigorta için amortisman defteri | 7 |
| `Automatic Insurance Posting` | Boolean |  | Sigortayı kendiliğinden kaydet | 8 |
| `Fixed Asset Nos.` | Code | 20 | Duran varlık numara serisi | 9 |
| `Insurance Nos.` | Code | 20 | Sigorta numara serisi | 10 |
| `Bonus Depreciation %` | Decimal |  | Ek amortisman oranı (%) | 11 |
| `Bonus Depr. Effective Date` | Date |  | Ek amortismanın geçerlilik tarihi | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default Depr. Book` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |
| `Insurance Depr. Book` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |
| `Fixed Asset Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Insurance Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## FA Allocation

Duran varlık tutarlarının hesaplara dağıtımı

> Tablo numarası 5615. SQL adı: Business Central'da `[ŞİRKET ADI$FA Allocation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Allocation]`.

**Birincil anahtar:** `Code`, `Allocation Type`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Account No.` | Code | 20 | Hesap numarası | 4 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 5 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 6 |
| `Allocation %` | Decimal |  | Dağıtım oranı (%) | 7 |
| `Allocation Type` | Enum |  | Dağıtım türü (0 Edinme, 1 Amortisman, 2 Değer düşüklüğü, 3 Değer artışı, 4 Özel 1, 5 Özel 2, 6 Elden çıkarma, 7 Bakım, 8 Kâr, 9 Zarar, 10 Defter değeri (kâr), 11 Defter değeri (zarar), 12 İstisnai amortisman) | 8 |
| `Account Name` | Text | 100 | Hesap adı; FlowField, SQL'de yok, kaynağı G/L Account | 9 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`FA Posting Group`](#fa-posting-group) | Code ile eşleşir |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## FA Posting Type Setup

Kayıt türlerinin amortisman ayarları

> Tablo numarası 5604. SQL adı: Business Central'da `[ŞİRKET ADI$FA Posting Type Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Posting Type Setup]`.

**Birincil anahtar:** `Depreciation Book Code`, `FA Posting Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 Değer düşüklüğü, 1 Değer artışı, 2 Özel 1, 3 Özel 2) | 1 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 2 |
| `Part of Book Value` | Boolean |  | Defter değerine dahil | 3 |
| `Part of Depreciable Basis` | Boolean |  | Amortisman matrahına dahil | 4 |
| `Include in Depr. Calculation` | Boolean |  | Amortisman hesabına dahil | 5 |
| `Include in Gain/Loss Calc.` | Boolean |  | Kâr/zarar hesabına dahil | 6 |
| `Reverse before Disposal` | Boolean |  | Elden çıkarmadan önce ters çevir | 7 |
| `Sign` | Option |  | İşaret (0 boş, 1 Borç, 2 Alacak) | 8 |
| `Depreciation Type` | Boolean |  | Amortisman türü | 9 |
| `Acquisition Type` | Boolean |  | Edinme türü | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |

## FA Reclass. Journal Line

Duran varlık yeniden sınıflama günlüğü satırları

> Tablo numarası 5624. SQL adı: Business Central'da `[ŞİRKET ADI$FA Reclass_ Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Reclass_ Journal Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `FA No.` | Code | 20 | Duran varlık numarası | 4 |
| `New FA No.` | Code | 20 | Yeni duran varlık numarası | 5 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 8 |
| `Reclassify Acq. Cost Amount` | Decimal |  | Sınıfı değişen edinme maliyeti tutarı | 9 |
| `Reclassify Acq. Cost %` | Decimal |  | Sınıfı değişen edinme maliyeti (%) | 10 |
| `Reclassify Acquisition Cost` | Boolean |  | Edinme maliyetini yeniden sınıfla | 11 |
| `Reclassify Depreciation` | Boolean |  | Amortismanı yeniden sınıfla | 12 |
| `Reclassify Write-Down` | Boolean |  | Değer düşüklüğünü yeniden sınıfla | 13 |
| `Reclassify Appreciation` | Boolean |  | Değer artışını yeniden sınıfla | 14 |
| `Reclassify Custom 1` | Boolean |  | Özel 1 tutarını yeniden sınıfla | 15 |
| `Reclassify Custom 2` | Boolean |  | Özel 2 tutarını yeniden sınıfla | 16 |
| `Reclassify Salvage Value` | Boolean |  | Hurda değerini yeniden sınıfla | 17 |
| `Insert Bal. Account` | Boolean |  | Karşı hesap ekle | 18 |
| `Description` | Text | 100 | Açıklama | 19 |
| `Document No.` | Code | 20 | Belge numarası | 20 |
| `Calc. DB1 Depr. Amount` | Boolean |  | Azalan bakiyeler tutarını hesapla | 22 |
| `Reclass. Derogatory` | Boolean |  | İstisnai amortismanı yeniden sınıfla | 5865 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6210 |
| `New Sust. Account No.` | Code | 20 | Yeni sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6211 |
| `Reclassify CO2e %` | Decimal |  | Yeniden sınıflanacak CO2 eşdeğeri yüzdesi; Sustainability eklentisi | 6212 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`FA Reclass. Journal Template`](#fa-reclass-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`FA Reclass. Journal Batch`](#fa-reclass-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `New FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `New Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |

## Depreciation Table Header

Kullanıcı tanımlı amortisman tablosu başlıkları

> Tablo numarası 5642. SQL adı: Business Central'da `[ŞİRKET ADI$Depreciation Table Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Depreciation Table Header]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Period Length` | Option |  | Dönem uzunluğu (0 Ay, 1 Dönem, 2 Çeyrek, 3 Yıl) | 3 |
| `Total No. of Units` | Decimal |  | Toplam birim sayısı | 4 |

## Depreciation Table Line

Kullanıcı tanımlı amortisman tablosu satırları

> Tablo numarası 5643. SQL adı: Business Central'da `[ŞİRKET ADI$Depreciation Table Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Depreciation Table Line]`.

**Birincil anahtar:** `Depreciation Table Code`, `Period No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Depreciation Table Code` | Code | 10 | Amortisman tablosu kodu | 1 |
| `Period No.` | Integer |  | Dönem numarası | 2 |
| `Period Depreciation %` | Decimal |  | Dönem amortisman oranı (%) | 3 |
| `No. of Units in Period` | Decimal |  | Dönemdeki birim sayısı | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Depreciation Table Code` | [`Depreciation Table Header`](#depreciation-table-header) | Code ile eşleşir |

## Main Asset Component

Ana varlığın bileşenleri

> Tablo numarası 5640. SQL adı: Business Central'da `[ŞİRKET ADI$Main Asset Component$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Main Asset Component]`.

**Birincil anahtar:** `Main Asset No.`, `FA No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Main Asset No.` | Code | 20 | Ana varlık numarası | 1 |
| `FA No.` | Code | 20 | Duran varlık numarası | 3 |
| `Description` | Text | 100 | Açıklama | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Main Asset No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |

## Maintenance

Bakım kodları

> Tablo numarası 5626. SQL adı: Business Central'da `[ŞİRKET ADI$Maintenance$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Maintenance]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Maintenance Ledger Entry

Bakım hareketleri

> Tablo numarası 5625. SQL adı: Business Central'da `[ŞİRKET ADI$Maintenance Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Maintenance Ledger Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 2 |
| `FA No.` | Code | 20 | Duran varlık numarası | 3 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 6 |
| `Document Date` | Date |  | Belge tarihi | 7 |
| `Document No.` | Code | 20 | Belge numarası | 8 |
| `External Document No.` | Code | 35 | Dış belge numarası | 9 |
| `Description` | Text | 100 | Açıklama | 10 |
| `Amount` | Decimal |  | Tutar | 12 |
| `Debit Amount` | Decimal |  | Borç tutarı | 13 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 14 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `FA No./Budgeted FA No.` | Code | 20 | Duran varlık numarası veya bütçelenen varlık numarası | 16 |
| `FA Subclass Code` | Code | 10 | Duran varlık alt sınıfı kodu | 17 |
| `FA Location Code` | Code | 10 | Duran varlık konumu kodu | 18 |
| `FA Posting Group` | Code | 20 | Duran varlık muhasebe grubu | 19 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 20 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 21 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 22 |
| `User ID` | Code | 50 | Kullanıcı | 24 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 25 |
| `Source Code` | Code | 10 | Kaynak kodu | 26 |
| `Reason Code` | Code | 10 | Neden kodu | 27 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 28 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 29 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 30 |
| `VAT Amount` | Decimal |  | KDV tutarı | 31 |
| `Gen. Posting Type` | Enum |  | Genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 32 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 33 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 34 |
| `FA Class Code` | Code | 10 | Duran varlık sınıfı kodu | 35 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 36 |
| `FA Exchange Rate` | Decimal |  | Duran varlık kuru | 37 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 38 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 39 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 40 |
| `Index Entry` | Boolean |  | Endeksleme kaydı | 41 |
| `Automatic Entry` | Boolean |  | Otomatik kayıt | 42 |
| `No. Series` | Code | 20 | Numara serisi | 43 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 44 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 45 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 46 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 47 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 48 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 49 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 50 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 51 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 52 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Derogatory Source Entry No.` | Integer |  | İstisnai amortismanın kaynak kaydı | 5865 |
| `Legacy Derogatory Ambiguous` | Boolean |  | Eski istisnai kayıt belirsiz | 5866 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `FA No./Budgeted FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Code ile eşleşir |
| `FA Location Code` | [`FA Location`](#fa-location) | Code ile eşleşir |
| `FA Posting Group` | [`FA Posting Group`](#fa-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `FA Class Code` | [`FA Class`](#fa-class) | Code ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |
| `Maintenance Code` | [`Maintenance`](#maintenance) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Reversed by Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Entry No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Derogatory Source Entry No.` | [`Maintenance Ledger Entry`](#maintenance-ledger-entry) | Entry No. ile eşleşir |

## Maintenance Registration

Bakım kayıtları

> Tablo numarası 5616. SQL adı: Business Central'da `[ŞİRKET ADI$Maintenance Registration$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Maintenance Registration]`.

**Birincil anahtar:** `FA No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `FA No.` | Code | 20 | Duran varlık numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Service Date` | Date |  | Bakım tarihi | 3 |
| `Maintenance Vendor No.` | Code | 20 | Bakımı yapan satıcı numarası | 4 |
| `Comment` | Text | 50 | Yorum | 5 |
| `Service Agent Name` | Text | 30 | Bakımı yapanın adı | 6 |
| `Service Agent Phone No.` | Text | 30 | Bakımı yapanın telefonu | 7 |
| `Service Agent Mobile Phone` | Text | 30 | Bakımı yapanın cep telefonu | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `Maintenance Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |

## Insurance

Sigorta poliçeleri

> Tablo numarası 5628. SQL adı: Business Central'da `[ŞİRKET ADI$Insurance$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Insurance]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Sigorta numarası | 1 |
| `Effective Date` | Date |  | Yürürlük tarihi | 2 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 3 |
| `Policy No.` | Text | 30 | Poliçe numarası | 4 |
| `Annual Premium` | Decimal |  | Yıllık prim | 6 |
| `Policy Coverage` | Decimal |  | Poliçe teminatı | 7 |
| `Total Value Insured` | Decimal |  | Toplam sigortalanan değer; FlowField, SQL'de yok, kaynağı Ins. Coverage Ledger Entry | 10 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 11 |
| `Insurance Type` | Code | 10 | Sigorta türü | 12 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 13 |
| `Insurance Vendor No.` | Code | 20 | Sigorta şirketinin satıcı numarası | 14 |
| `FA Class Code` | Code | 10 | Duran varlık sınıfı kodu | 15 |
| `FA Subclass Code` | Code | 10 | Duran varlık alt sınıfı kodu | 16 |
| `FA Location Code` | Code | 10 | Duran varlık konumu kodu | 17 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 18 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 19 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 20 |
| `Blocked` | Boolean |  | Bloke | 32 |
| `Description` | Text | 100 | Açıklama | 33 |
| `Search Description` | Code | 100 | Arama açıklaması | 34 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 35 |
| `No. Series` | Code | 20 | Numara serisi | 36 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Insurance Type` | [`Insurance Type`](#insurance-type) | Code ile eşleşir |
| `Insurance Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `FA Class Code` | [`FA Class`](#fa-class) | Code ile eşleşir |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Code ile eşleşir |
| `FA Location Code` | [`FA Location`](#fa-location) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Insurance Type

Sigorta türleri

> Tablo numarası 5630. SQL adı: Business Central'da `[ŞİRKET ADI$Insurance Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Insurance Type]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Ins. Coverage Ledger Entry

Sigorta teminatı hareketleri

> Tablo numarası 5629. SQL adı: Business Central'da `[ŞİRKET ADI$Ins_ Coverage Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Ins_ Coverage Ledger Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 2 |
| `Disposed FA` | Boolean |  | Elden çıkarılan duran varlık | 3 |
| `FA No.` | Code | 20 | Duran varlık numarası | 4 |
| `FA Description` | Text | 100 | Duran varlık açıklaması | 5 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 6 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 7 |
| `Document Date` | Date |  | Belge tarihi | 8 |
| `Document No.` | Code | 20 | Belge numarası | 9 |
| `External Document No.` | Code | 35 | Dış belge numarası | 10 |
| `Amount` | Decimal |  | Tutar | 14 |
| `Description` | Text | 100 | Açıklama | 16 |
| `FA Class Code` | Code | 10 | Duran varlık sınıfı kodu | 17 |
| `FA Subclass Code` | Code | 10 | Duran varlık alt sınıfı kodu | 18 |
| `FA Location Code` | Code | 10 | Duran varlık konumu kodu | 19 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 20 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 21 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 22 |
| `User ID` | Code | 50 | Kullanıcı | 23 |
| `Source Code` | Code | 10 | Kaynak kodu | 24 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 25 |
| `Reason Code` | Code | 10 | Neden kodu | 26 |
| `Index Entry` | Boolean |  | Endeksleme kaydı | 27 |
| `No. Series` | Code | 20 | Numara serisi | 28 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Insurance No.` | [`Insurance`](#insurance) | No. ile eşleşir |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `FA Class Code` | [`FA Class`](#fa-class) | Code ile eşleşir |
| `FA Subclass Code` | [`FA Subclass`](#fa-subclass) | Code ile eşleşir |
| `FA Location Code` | [`FA Location`](#fa-location) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Insurance Journal Line

Kaydedilmemiş sigorta günlüğü satırları

> Tablo numarası 5635. SQL adı: Business Central'da `[ŞİRKET ADI$Insurance Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Insurance Journal Line]`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 4 |
| `FA No.` | Code | 20 | Duran varlık numarası | 6 |
| `FA Description` | Text | 100 | Duran varlık açıklaması | 7 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 8 |
| `Document Type` | Enum |  | Belge türü (0 boş, 2 Fatura, 3 Alacak dekontu) | 9 |
| `Document Date` | Date |  | Belge tarihi | 10 |
| `Document No.` | Code | 20 | Belge numarası | 11 |
| `External Document No.` | Code | 35 | Dış belge numarası | 12 |
| `Amount` | Decimal |  | Tutar | 13 |
| `Description` | Text | 100 | Açıklama | 14 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 15 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 16 |
| `Reason Code` | Code | 10 | Neden kodu | 17 |
| `Source Code` | Code | 10 | Kaynak kodu | 18 |
| `Index Entry` | Boolean |  | Endeksleme kaydı | 20 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 21 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Insurance Journal Template`](#insurance-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Insurance Journal Batch`](#insurance-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Insurance No.` | [`Insurance`](#insurance) | No. ile eşleşir |
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Insurance Register

Sigorta kayıt defteri

> Tablo numarası 5636. SQL adı: Business Central'da `[ŞİRKET ADI$Insurance Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Insurance Register]`.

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
| `From Entry No.` | [`Ins. Coverage Ledger Entry`](#ins-coverage-ledger-entry) | Entry No. ile eşleşir |
| `To Entry No.` | [`Ins. Coverage Ledger Entry`](#ins-coverage-ledger-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## FA Journal Setup

Amortisman defterine göre kullanılacak günlükler

> Tablo numarası 5605. SQL adı: Business Central'da `[ŞİRKET ADI$FA Journal Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Journal Setup]`.

**Birincil anahtar:** `Depreciation Book Code`, `User ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 1 |
| `User ID` | Code | 50 | Kullanıcı | 2 |
| `FA Jnl. Template Name` | Code | 10 | Duran varlık günlüğü şablonu adı | 3 |
| `FA Jnl. Batch Name` | Code | 10 | Duran varlık günlüğü grubu adı | 4 |
| `Gen. Jnl. Template Name` | Code | 10 | Genel günlük şablonu adı | 5 |
| `Gen. Jnl. Batch Name` | Code | 10 | Genel günlük grubu adı | 6 |
| `Insurance Jnl. Template Name` | Code | 10 | Sigorta günlüğü şablonu adı | 7 |
| `Insurance Jnl. Batch Name` | Code | 10 | Sigorta günlüğü grubu adı | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Depreciation Book Code` | [`Depreciation Book`](#depreciation-book) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `FA Jnl. Template Name` | [`FA Journal Template`](#fa-journal-template) | Name ile eşleşir |
| `FA Jnl. Batch Name` | [`FA Journal Batch`](#fa-journal-batch) | Name ile eşleşir; Journal Template Name = FA Jnl. Template Name |
| `Gen. Jnl. Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Gen. Jnl. Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Gen. Jnl. Template Name |
| `Insurance Jnl. Template Name` | [`Insurance Journal Template`](#insurance-journal-template) | Name ile eşleşir |
| `Insurance Jnl. Batch Name` | [`Insurance Journal Batch`](#insurance-journal-batch) | Name ile eşleşir; Journal Template Name = Insurance Jnl. Template Name |

## FA Posting Type

Duran varlık kayıt türlerinin adları

> Tablo numarası 5644. SQL adı: Business Central'da `[ŞİRKET ADI$FA Posting Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Posting Type]`.

**Birincil anahtar:** `FA Posting Type No.`, `FA Posting Type Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `FA Posting Type No.` | Integer |  | Kayıt türünün numarası | 1 |
| `FA Posting Type Name` | Text | 50 | Kayıt türünün adı | 2 |
| `FA Entry` | Boolean |  | Duran varlık kaydında kullanılır | 3 |
| `G/L Entry` | Boolean |  | Muhasebe kaydında kullanılır | 4 |
| `Entry No.` | Integer |  | Kayıt numarası | 5 |

## FA Date Type

Duran varlık tarih türlerinin adları

> Tablo numarası 5645. SQL adı: Business Central'da `[ŞİRKET ADI$FA Date Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Date Type]`.

**Birincil anahtar:** `FA Date Type No.`, `FA Date Type Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `FA Date Type No.` | Integer |  | Tarih türünün numarası | 1 |
| `FA Date Type Name` | Text | 50 | Tarih türünün adı | 2 |
| `FA Entry` | Boolean |  | Duran varlık kaydında kullanılır | 3 |
| `G/L Entry` | Boolean |  | Muhasebe kaydında kullanılır | 4 |
| `Entry No.` | Integer |  | Kayıt numarası | 5 |

## FA Matrix Posting Type

Duran varlık matrisindeki kayıt türleri

> Tablo numarası 5647. SQL adı: Business Central'da `[ŞİRKET ADI$FA Matrix Posting Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Matrix Posting Type]`.

**Birincil anahtar:** `Entry No.`, `FA Posting Type Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `FA Posting Type Name` | Text | 50 | Kayıt türünün adı | 2 |

## FA Reclass. Journal Batch

Duran varlık yeniden sınıflama günlüğü grupları

> Tablo numarası 5623. SQL adı: Business Central'da `[ŞİRKET ADI$FA Reclass_ Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Reclass_ Journal Batch]`.

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı FA Reclass. Journal Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`FA Reclass. Journal Template`](#fa-reclass-journal-template) | Name ile eşleşir |

## FA Reclass. Journal Template

Duran varlık yeniden sınıflama günlüğü şablonları

> Tablo numarası 5622. SQL adı: Business Central'da `[ŞİRKET ADI$FA Reclass_ Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$FA Reclass_ Journal Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 16 |
| `Increment Batch Name` | Boolean |  | Grup adını artır | 30 |

## Insurance Journal Batch

Sigorta günlüğü grupları

> Tablo numarası 5634. SQL adı: Business Central'da `[ŞİRKET ADI$Insurance Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Insurance Journal Batch]`.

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
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Insurance Journal Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Insurance Journal Template`](#insurance-journal-template) | Name ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Insurance Journal Template

Sigorta günlüğü şablonları

> Tablo numarası 5633. SQL adı: Business Central'da `[ŞİRKET ADI$Insurance Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Insurance Journal Template]`.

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

## Adv. Bonus Depreciation Setup

Varlık alt sınıfına göre ek (bonus) amortisman ayarları

> Tablo numarası 5610. SQL adı: Business Central'da `[ŞİRKET ADI$Adv_ Bonus Depreciation Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Adv_ Bonus Depreciation Setup]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Effective Date` | Date |  | Yürürlük tarihi | 2 |
| `FA Class Code` | Code | 10 | Duran varlık sınıfı kodu | 3 |
| `Bonus Depreciation %` | Decimal |  | Ek amortisman oranı (%) | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FA Class Code` | [`FA Class`](#fa-class) | Code ile eşleşir |

## Total Value Insured

Duran varlığın poliçe bazında sigortalanan değeri

> Tablo numarası 5650. SQL adı: Business Central'da `[ŞİRKET ADI$Total Value Insured$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Total Value Insured]`.

**Birincil anahtar:** `FA No.`, `Insurance No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `FA No.` | Code | 20 | Duran varlık numarası | 1 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Total Value Insured` | Decimal |  | Toplam sigortalanan değer | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `FA No.` | [`Fixed Asset`](#fixed-asset) | No. ile eşleşir |
| `Insurance No.` | [`Insurance`](#insurance) | No. ile eşleşir |
