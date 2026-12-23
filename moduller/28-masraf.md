# Çalışan Masrafları Modülü

[← Ana sayfa](../README.md) · 52 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Expense`](#expense) | Çalışanların tek tek masrafları | 70 |
| [`Expense Itemization`](#expense-itemization) | Masrafın dökümü (otel, yemek vb.) | 11 |
| [`Expense VAT Specification`](#expense-vat-specification) | Masraf fişinin KDV dökümü | 17 |
| [`Expense Participant`](#expense-participant) | Masrafın katılımcıları (ağırlama) | 11 |
| [`Expense Per Diem`](#expense-per-diem) | Masrafın günlük harcırah satırları | 15 |
| [`Expense Vendor`](#expense-vendor) | Masraflarda görülen işletmeler | 10 |
| [`Expense Policy Evaluation`](#expense-policy-evaluation) | Masrafın şirket kurallarına göre denetim sonuçları | 11 |
| [`Expense Rule Violation`](#expense-rule-violation) | Masrafın kural ihlalleri | 3 |
| [`Expense Report Header`](#expense-report-header) | Açık masraf raporu başlıkları | 62 |
| [`Expense Report Line`](#expense-report-line) | Açık masraf raporu satırları | 87 |
| [`Expense Report Line Item`](#expense-report-line-item) | Masraf raporu satırının dökümü | 13 |
| [`Expense Report Line VAT Spec.`](#expense-report-line-vat-spec) | Masraf raporu satırının KDV dökümü | 34 |
| [`Expense Report Line Particip.`](#expense-report-line-particip) | Masraf raporu satırının katılımcıları | 13 |
| [`Expense Report Line Per Diem`](#expense-report-line-per-diem) | Masraf raporu satırının harcırah günleri | 17 |
| [`Expense Report Comment Line`](#expense-report-comment-line) | Masraf raporu yorumları | 6 |
| [`Expense Report Rule Violation`](#expense-report-rule-violation) | Masraf raporunun kural ihlalleri | 4 |
| [`Exp. Report Change Log Entry`](#exp-report-change-log-entry) | Masraf raporunda yapılan değişiklikler | 11 |
| [`Posted Expense Report Header`](#posted-expense-report-header) | Kaydedilmiş masraf raporu başlıkları | 44 |
| [`Posted Expense Report Line`](#posted-expense-report-line) | Kaydedilmiş masraf raporu satırları | 92 |
| [`Posted Exp. Rep. Line Item`](#posted-exp-rep-line-item) | Kaydedilmiş masraf satırının dökümü | 13 |
| [`Posted Exp. Rep. Line VAT Spec`](#posted-exp-rep-line-vat-spec) | Kaydedilmiş masraf satırının KDV dökümü | 34 |
| [`Posted Exp. Rep. Line Particip`](#posted-exp-rep-line-particip) | Kaydedilmiş masraf satırının katılımcıları | 13 |
| [`Posted Exp. Rep. Line Per Diem`](#posted-exp-rep-line-per-diem) | Kaydedilmiş masraf satırının harcırah günleri | 17 |
| [`Posted Exp. Policy Evaluation`](#posted-exp-policy-evaluation) | Kaydedilmiş masrafın kural denetimi sonuçları | 11 |
| [`Expense Ledger Entry`](#expense-ledger-entry) | Masraf hareketleri | 44 |
| [`Expense User`](#expense-user) | Masraf girebilen kullanıcılar | 22 |
| [`Traveler`](#traveler) | Seyahat edenler | 5 |
| [`Expense Team`](#expense-team) | Masraf ekipleri | 3 |
| [`Expense Category`](#expense-category) | Masraf kategorileri | 16 |
| [`Expense Subcategory`](#expense-subcategory) | Masraf alt kategorileri | 10 |
| [`Expense Group`](#expense-group) | Masraf grupları | 2 |
| [`Expense Location`](#expense-location) | Masraf yerleri (harcırah için) | 5 |
| [`Expense Posting Group`](#expense-posting-group) | Masraf muhasebe grupları | 7 |
| [`Expense Payment Method`](#expense-payment-method) | Masraf ödeme yöntemleri | 3 |
| [`Expense Vehicle Type`](#expense-vehicle-type) | Yol masrafı araç türleri | 2 |
| [`Mileage Rate Setup`](#mileage-rate-setup) | Araç türüne göre yol ücretleri | 6 |
| [`Expense Policy`](#expense-policy) | Yazıyla tanımlanan masraf kuralları | 7 |
| [`Expense Rule Header`](#expense-rule-header) | Masraf kuralları (limit, zorunlu bilgi) | 8 |
| [`Expense Rule Condition`](#expense-rule-condition) | Masraf kuralının koşulları | 6 |
| [`Expense Approval Setup`](#expense-approval-setup) | Masraf onaylayanları | 5 |
| [`Expense Alternate Approver`](#expense-alternate-approver) | Yedek onaylayanlar | 4 |
| [`Expense Agent Setup`](#expense-agent-setup) | Masraf yönetimi kurulumu (tek satır) | 66 |
| [`EA Corp Card`](#ea-corp-card) | Şirket kredi kartları | 13 |
| [`EA Corp Card Provider`](#ea-corp-card-provider) | Kart sağlayıcıları (bankalar) | 14 |
| [`EA Corp Card Statement`](#ea-corp-card-statement) | İçe alınan kart ekstreleri | 34 |
| [`EA Corp Card Trans`](#ea-corp-card-trans) | Kart işlemleri | 28 |
| [`EA Corp Card Trans Detail`](#ea-corp-card-trans-detail) | Kart işlemlerinin dökümü | 8 |
| [`EA Corp Card Settlement`](#ea-corp-card-settlement) | Kart borcunun ödenmesi | 24 |
| [`EA Corp Card Settlement Line`](#ea-corp-card-settlement-line) | Kart ödemesinin kapattığı ekstreler | 8 |
| [`EA Corp Card Exception`](#ea-corp-card-exception) | Kart işlemlerindeki sorunlar | 9 |
| [`EA Corp Card MCC Map`](#ea-corp-card-mcc-map) | İşletme kategorisi kodu ile masraf kategorisi eşlemesi | 6 |
| [`EA Corp Card Merchant Rule`](#ea-corp-card-merchant-rule) | İşletme adına göre masraf kategorisi kuralları | 6 |

## Expense

Çalışanların tek tek masrafları

> Tablo numarası 6900. SQL adı: `[ŞİRKET ADI$Expense$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası | 2 |
| `Expense Report No.` | Code | 20 | Masraf raporu numarası | 3 |
| `Expense Category` | Code | 20 | Masraf kategorisi | 4 |
| `Expense Ext. Doc. No.` | Code | 30 | Fiş veya fatura numarası | 39 |
| `Expense Subcategory` | Code | 20 | Masraf alt kategorisi | 38 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 40 |
| `Status` | Enum |  | Durum (0 Açık, 1 Serbest bırakıldı, 2 Onay bekliyor, 3 Gönderildi) | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Justification` | Text | 100 | Gerekçe | 7 |
| `Expense Date` | Date |  | Masraf tarihi | 8 |
| `Expense Time` | Time |  | Masraf saati | 9 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 10 |
| `Amount` | Decimal |  | Tutar | 11 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 12 |
| `Merchant Name` | Text | 100 | İşletme (satıcı) adı | 13 |
| `Receipt Attached` | Boolean |  | Fişi ekli | 14 |
| `Receipt Entry` | Integer |  | Fişin kayıt numarası | 15 |
| `Extraction Confidence` | Integer |  | Fişten okuma güveni | 16 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 17 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 18 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 19 |
| `Refundable` | Boolean |  | Geri ödenebilir | 20 |
| `Billable` | Boolean |  | Müşteriye yansıtılabilir | 21 |
| `Billable to Customer` | Code | 20 | Yansıtılacak müşteri | 22 |
| `Expense Location` | Code | 30 | Masraf yeri | 23 |
| `Starting Date and Time` | DateTime |  | Başlangıç zamanı | 24 |
| `Ending Date and Time` | DateTime |  | Bitiş zamanı | 25 |
| `Non-Refundable Amount` | Decimal |  | Geri ödenmeyecek tutar | 26 |
| `Mileage` | Decimal |  | Kat edilen yol | 27 |
| `Starting Point` | Text | 2048 | Başlangıç noktası | 28 |
| `Ending Point` | Text | 2048 | Bitiş noktası | 29 |
| `Round Trip` | Boolean |  | Gidiş dönüş | 53 |
| `Reimbursable Amount` | Decimal |  | Geri ödenecek tutar | 30 |
| `Reimbursable Amount (LCY)` | Decimal |  | Geri ödenecek tutar, yerel para biriminde | 31 |
| `No. Series` | Code | 20 | Numara serisi | 32 |
| `Credit Card Feed No.` | Integer |  | Kredi kartı hareketi numarası | 33 |
| `Corporate Card Id` | Code | 50 | Şirket kartı kimliği | 107 |
| `Card Expense Awaiting Report` | Boolean |  | Kart masrafı rapor bekliyor; FlowField, SQL'de yok, kaynağı Expense | 108 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 34 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 35 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 36 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 37 |
| `Applied Rule Id` | Guid |  | Uygulanan kural | 41 |
| `Created By` | Code | 50 | Oluşturan kullanıcı; kaldırılacak | 42 |
| `Reimbursement Type` | Enum |  | Geri ödeme türü (0 boş, 1 Şirket ödedi, 2 Çalışan ödedi, 3 Şirket kartı) | 43 |
| `Rule Violations` | Boolean |  | Kural ihlali sayısı; FlowField, SQL'de yok, kaynağı Expense Rule Violation | 44 |
| `Expense Detail Required` | Enum |  | Ayrıntı zorunlu (0 Yok, 1 Döküm, 2 Katılımcılar, 3 Harcırah, 4 Yol) | 45 |
| `Job No.` | Code | 20 | Proje numarası | 46 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 47 |
| `Refundable Amount` | Decimal |  | Geri ödenebilir tutar | 48 |
| `Refundable Amount (LCY)` | Decimal |  | Geri ödenebilir tutar, yerel para biriminde | 49 |
| `Posted Expense Report No.` | Code | 20 | Kaydedilmiş masraf raporu numarası | 50 |
| `Non-Refundable Amount (LCY)` | Decimal |  | Geri ödenmeyecek tutar, yerel para biriminde | 51 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 52 |
| `Created By Exp. User Id` | Guid |  | Oluşturan masraf kullanıcısı | 54 |
| `Modified By Exp. User Id` | Guid |  | Değiştiren masraf kullanıcısı | 55 |
| `Merchant Registration No.` | Text | 50 | İşletmenin sicil numarası | 60 |
| `Merchant VAT Registration No.` | Text | 20 | İşletmenin vergi numarası | 61 |
| `Expense Vendor No.` | Code | 20 | Masraf satıcısı numarası | 62 |
| `Vehicle Type` | Code | 20 | Araç türü | 63 |
| `Source` | Enum |  | Kaynak (0 Elle, 1 Şirket kartı) | 64 |
| `No Receipt Type` | Enum |  | Fişsiz masrafın türü (0 boş, 1 Fiş kayıp, 2 Fiş gerekmiyor) | 200 |
| `No Receipt Reason` | Text | 250 | Fiş olmama nedeni | 201 |
| `No Receipt Declaration ID` | Guid |  | Fişsiz masraf beyanı numarası | 202 |
| `Compliance Status` | Enum |  | Kurallara uygunluk durumu (0 Denetlenmedi, 1 Uygun, 2 Uygun değil) | 204 |
| `No Receipt Generated At` | DateTime |  | Beyanın oluşturulma zamanı | 206 |
| `No Receipt Generated By` | Code | 50 | Beyanı oluşturan | 207 |
| `Start Time Zone` | Text | 180 | Başlangıç saat dilimi | 208 |
| `End Time Zone` | Text | 180 | Bitiş saat dilimi | 209 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | No. ile eşleşir |
| `Expense Category` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Expense Subcategory` | [`Expense Subcategory`](#expense-subcategory) | Code ile eşleşir; Expense Category Code = Expense Category |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Payment Method Code` | [`Expense Payment Method`](#expense-payment-method) | Code ile eşleşir |
| `Billable to Customer` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Expense Location` | [`Expense Location`](#expense-location) | No. ile eşleşir |
| `Corporate Card Id` | [`EA Corp Card`](#ea-corp-card) | Card Id ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Created By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Posted Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | No. ile eşleşir |
| `Expense Vendor No.` | [`Expense Vendor`](#expense-vendor) | No. ile eşleşir |
| `Vehicle Type` | [`Expense Vehicle Type`](#expense-vehicle-type) | Code ile eşleşir |

## Expense Itemization

Masrafın dökümü (otel, yemek vb.)

> Tablo numarası 6902. SQL adı: `[ŞİRKET ADI$Expense Itemization$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense No.` | Code | 20 | Masraf numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 4 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Start Date` | Date |  | Başlangıç tarihi | 7 |
| `Quantity` | Decimal |  | Miktar | 8 |
| `Daily Rate` | Decimal |  | Günlük tutar | 9 |
| `Amount` | Decimal |  | Tutar | 10 |
| `Refundable` | Boolean |  | Geri ödenebilir | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |

## Expense VAT Specification

Masraf fişinin KDV dökümü

> Tablo numarası 6918. SQL adı: `[ŞİRKET ADI$Expense VAT Specification$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense No.` | Code | 20 | Masraf numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `VAT %` | Decimal |  | KDV oranı (%) | 10 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 11 |
| `VAT Amount` | Decimal |  | KDV tutarı | 12 |
| `Amount` | Decimal |  | Tutar | 13 |
| `VAT Difference` | Decimal |  | KDV farkı | 14 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 20 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 21 |
| `VAT Amount (LCY)` | Decimal |  | KDV tutarı, yerel para biriminde | 24 |
| `VAT Base Amount (LCY)` | Decimal |  | KDV matrahı, yerel para biriminde | 25 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 26 |
| `Expense Category` | Code | 20 | Masraf kategorisi | 27 |
| `Expense Subcategory` | Code | 20 | Masraf alt kategorisi | 28 |
| `Source` | Enum |  | Kaynak (0 Yapay zekâ aracısı, 1 Elle, 2 Elle değiştirildi) | 40 |
| `Confidence` | Decimal |  | Okuma güveni | 41 |
| `Reasoning` | Blob |  | Gerekçe | 42 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Expense Category` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Expense Subcategory` | [`Expense Subcategory`](#expense-subcategory) | Code ile eşleşir; Expense Category Code = Expense Category |

## Expense Participant

Masrafın katılımcıları (ağırlama)

> Tablo numarası 6904. SQL adı: `[ŞİRKET ADI$Expense Participant$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense No.` | Code | 20 | Masraf numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 4 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 5 |
| `Participant Type` | Enum |  | Katılımcı türü (0 Çalışan, 1 Dış) | 6 |
| `Participant Employee No.` | Code | 20 | Katılımcının çalışan numarası | 7 |
| `Participant Name` | Text | 100 | Katılımcının adı | 8 |
| `Participant Organization` | Text | 100 | Katılımcının kurumu | 9 |
| `Participant Country/Region` | Code | 10 | Katılımcının ülkesi | 10 |
| `Participant Title` | Text | 30 | Katılımcının unvanı | 11 |
| `Participant Email` | Text | 80 | Katılımcının e-postası | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Participant Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Participant Type = Employee iken |
| `Participant Country/Region` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Expense Per Diem

Masrafın günlük harcırah satırları

> Tablo numarası 6905. SQL adı: `[ŞİRKET ADI$Expense Per Diem$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense No.` | Code | 20 | Masraf numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 4 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 5 |
| `Expense Location` | Code | 30 | Masraf yeri | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Date` | Date |  | Tarih | 8 |
| `Breakfast` | Boolean |  | Kahvaltı verildi | 9 |
| `Lunch` | Boolean |  | Öğle yemeği verildi | 10 |
| `Dinner` | Boolean |  | Akşam yemeği verildi | 11 |
| `Per Diem Amount` | Decimal |  | Harcırah tutarı | 12 |
| `Original Per Diem Amount` | Decimal |  | İlk harcırah tutarı | 13 |
| `Breakfast Reduction Percent` | Decimal |  | Kahvaltı kesintisi (%) | 14 |
| `Lunch Reduction Percent` | Decimal |  | Öğle yemeği kesintisi (%) | 15 |
| `Dinner Reduction Percent` | Decimal |  | Akşam yemeği kesintisi (%) | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Expense Location` | [`Expense Location`](#expense-location) | No. ile eşleşir |

## Expense Vendor

Masraflarda görülen işletmeler

> Tablo numarası 6937. SQL adı: `[ŞİRKET ADI$Expense Vendor$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Status` | Enum |  | Durum (0 Eşleşmedi, 1 Eşleşti, 2 Onay bekliyor, 3 Onaylandı, 4 Reddedildi) | 3 |
| `Approval Date` | Date |  | Onay tarihi | 4 |
| `Approved By` | Code | 50 | Onaylayan kullanıcı | 5 |
| `Rejection Reason` | Text | 250 | Ret nedeni | 6 |
| `Registration Number` | Text | 50 | Sicil numarası | 25 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 86 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 190 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |

## Expense Policy Evaluation

Masrafın şirket kurallarına göre denetim sonuçları

> Tablo numarası 7096. SQL adı: `[ŞİRKET ADI$Expense Policy Evaluation$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Subject Type`, `Subject System Id`, `Policy System Id`, `Subject Version`, `Policy Version`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Subject System Id` | Guid |  | Denetlenen kaydın SystemId değeri | 1 |
| `Policy System Id` | Guid |  | Kuralın SystemId değeri | 2 |
| `Subject Version` | Integer |  | Denetlenen kaydın sürümü | 3 |
| `Policy Version` | Integer |  | Kuralın sürümü | 4 |
| `Subject Type` | Enum |  | Denetlenen kaydın türü | 5 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 6 |
| `Reason` | Text | 2048 | Neden | 7 |
| `Policy Text` | Text | 2048 | Kural metni | 8 |
| `Evaluated At` | DateTime |  | Denetim zamanı | 9 |
| `Compliant` | Boolean |  | Kurala uygun | 10 |
| `Is Current` | Boolean |  | Güncel sonuç; FlowField, SQL'de yok, kaynağı Expense Policy | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Policy System Id` | [`Expense Policy`](#expense-policy) | SystemId ile eşleşir |

## Expense Rule Violation

Masrafın kural ihlalleri

> Tablo numarası 6903. SQL adı: `[ŞİRKET ADI$Expense Rule Violation$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense No.` | Code | 20 | Masraf numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Description` | Text | 500 | Açıklama | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |

## Expense Report Header

Açık masraf raporu başlıkları

> Tablo numarası 6906. SQL adı: `[ŞİRKET ADI$Expense Report Header$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası | 2 |
| `Expense User Name` | Text | 100 | Masraf kullanıcısının adı | 3 |
| `Expense Report Date` | Date |  | Masraf raporu tarihi | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Expense Report Line | 10 |
| `Non-Refundable Amount (LCY)` | Decimal |  | Geri ödenmeyecek tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Expense Report Line | 12 |
| `Reimbursable Amount` | Decimal |  | Geri ödenecek tutar; FlowField, SQL'de yok, kaynağı Expense Report Line | 13 |
| `Reimbursable Amount (LCY)` | Decimal |  | Geri ödenecek tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Expense Report Line | 14 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 15 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 16 |
| `Employee Posting Group` | Code | 20 | Çalışan muhasebe grubu | 17 |
| `Language Code` | Code | 10 | Dil kodu | 18 |
| `Comment` | Boolean |  | Yorum var mı | 19 |
| `Reason Code` | Code | 10 | Neden kodu | 20 |
| `No. Series` | Code | 20 | Numara serisi | 21 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 22 |
| `Status` | Enum |  | Durum (0 Açık, 1 Onay bekliyor, 2 Serbest bırakıldı, 3 Onaylandı, 4 Reddedildi, 5 Ödemeye işlendi, 6 Tamamlandı, 7 Ara onaylı) | 23 |
| `Anti-Corruption Attestation` | Boolean |  | Yolsuzlukla mücadele beyanı | 24 |
| `Anti-Corruption Description` | Text | 100 | Yolsuzlukla mücadele açıklaması | 25 |
| `Corrected` | Boolean |  | Düzeltildi | 26 |
| `Responsibility Center` | Code | 20 | Sorumluluk merkezi | 27 |
| `Reimbursement Currency Code` | Code | 10 | Geri ödeme para birimi kodu | 28 |
| `Corrected Document No.` | Code | 20 | Düzeltilen belge numarası | 29 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 30 |
| `VAT Amount (LCY)` | Decimal |  | KDV tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Expense Report Line | 31 |
| `Amount without VAT (LCY)` | Decimal |  | KDV hariç tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Expense Report Line | 32 |
| `Refundable Amount (LCY)` | Decimal |  | Geri ödenebilir tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Expense Report Line | 33 |
| `Refundable Amount` | Decimal |  | Geri ödenebilir tutar; FlowField, SQL'de yok, kaynağı Expense Report Line | 34 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 40 |
| `Submission DateTime` | DateTime |  | Onaya gönderme zamanı | 42 |
| `Approved/Rejected DateTime` | DateTime |  | Onay veya ret zamanı | 43 |
| `Approved/Rejected By` | Code | 50 | Onaylayan veya reddeden | 44 |
| `Approved/Rejected Exp.User No.` | Code | 50 | Onaylayan veya reddeden kullanıcı numarası | 441 |
| `Approved/Rejected Exp.UserName` | Text | 100 | Onaylayan veya reddeden kullanıcı adı; FlowField, SQL'de yok, kaynağı Expense User | 442 |
| `Approver Expense User No.` | Code | 20 | Onaylayacak masraf kullanıcısı numarası | 45 |
| `Approver Expense User ID` | Code | 50 | Onaylayacak masraf kullanıcısı | 46 |
| `Created By` | Code | 50 | Oluşturan kullanıcı | 47 |
| `Approver Comment` | Blob |  | Onaylayanın yorumu | 48 |
| `Submitter Comment` | Blob |  | Gönderenin yorumu | 49 |
| `Reimbursement Currency Factor` | Decimal |  | Geri ödeme kur çarpanı | 50 |
| `Pending Approval By` | Code | 20 | Onayı beklenen kişi; FlowFilter, SQL'de yok; kaldırılacak | 55 |
| `Submitter Expense User No.` | Code | 20 | Gönderen masraf kullanıcısı numarası | 56 |
| `Submitter Expense User ID` | Code | 50 | Gönderen masraf kullanıcısı | 57 |
| `Created By Exp. User Id` | Guid |  | Oluşturan masraf kullanıcısı | 58 |
| `Modified By Exp. User Id` | Guid |  | Değiştiren masraf kullanıcısı | 59 |
| `Posting No.` | Code | 20 | Oluşacak kayıtlı belge numarası | 63 |
| `Last Posting No.` | Code | 20 | Son kayıtlı belge numarası | 65 |
| `Has VAT Specification` | Boolean |  | KDV dökümü var; FlowField, SQL'de yok, kaynağı Expense Report Line VAT Spec. | 66 |
| `Approved Reclaim VAT (LCY)` | Decimal |  | Geri alınması onaylanan KDV, yerel para biriminde; FlowField, SQL'de yok, kaynağı Expense Report Line VAT Spec. | 67 |
| `Final Approver No.` | Code | 20 | Son onaylayan numarası | 68 |
| `Final Approver Name` | Text | 100 | Son onaylayanın adı; FlowField, SQL'de yok, kaynağı Expense User | 69 |
| `Interim Approver No.` | Code | 20 | Ara onaylayan numarası | 70 |
| `Interim Approver Name` | Text | 100 | Ara onaylayanın adı; FlowField, SQL'de yok, kaynağı Expense User | 71 |
| `Alternate Approver No.` | Code | 20 | Yedek onaylayan numarası | 72 |
| `Alternate Approver Name` | Text | 100 | Yedek onaylayanın adı; FlowField, SQL'de yok, kaynağı Expense User | 73 |
| `Primary Final Approver No.` | Code | 20 | Asıl son onaylayan numarası | 74 |
| `Primary Interim Approver No.` | Code | 20 | Asıl ara onaylayan numarası | 75 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 100 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 101 |
| `Travel Request SystemId` | Guid |  | Seyahat talebinin SystemId değeri; FlowField, SQL'de yok, kaynağı Spend Request | 102 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Employee Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Reimbursement Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Approved/Rejected By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Approved/Rejected Exp.User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Approver Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Approver Expense User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Created By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Submitter Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Submitter Expense User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Last Posting No.` | [`Expense Report Header`](#expense-report-header) | No. ile eşleşir |
| `Final Approver No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Interim Approver No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Alternate Approver No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Primary Final Approver No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Primary Interim Approver No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |

## Expense Report Line

Açık masraf raporu satırları

> Tablo numarası 6907. SQL adı: `[ŞİRKET ADI$Expense Report Line$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası | 1 |
| `Expense No.` | Code | 20 | Masraf numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Expense Category` | Code | 20 | Masraf kategorisi | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Justification` | Text | 100 | Gerekçe | 7 |
| `Additional Information` | Text | 100 | Ek bilgi | 8 |
| `Expense Date` | Date |  | Masraf tarihi | 9 |
| `Expense Currency Code` | Code | 10 | Masrafın para birimi kodu | 10 |
| `Amount` | Decimal |  | Tutar | 11 |
| `VAT Liable` | Boolean |  | KDV'ye tabi | 12 |
| `Amount without VAT` | Decimal |  | KDV hariç tutar | 13 |
| `VAT Amount` | Decimal |  | KDV tutarı | 14 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 15 |
| `Merchant Name` | Text | 100 | İşletme (satıcı) adı | 16 |
| `Reimbursement Type` | Enum |  | Geri ödeme türü (0 boş, 1 Şirket ödedi, 2 Çalışan ödedi, 3 Şirket kartı) | 17 |
| `Receipt Attached` | Boolean |  | Fişi ekli | 18 |
| `Receipt Entry` | Integer |  | Fişin kayıt numarası | 19 |
| `Account Type` | Enum |  | Hesap türü (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Banka hesabı) | 20 |
| `Account No.` | Code | 20 | Hesap numarası | 21 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 22 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 23 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 24 |
| `Refundable` | Boolean |  | Geri ödenebilir | 25 |
| `Purchase Invoice` | Boolean |  | Satınalma faturasında | 26 |
| `Posted Purch. Invoice No.` | Code | 20 | Kaydedilmiş alış faturası numarası | 27 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 28 |
| `Posted Date` | Date |  | Kaydedilme tarihi | 29 |
| `Billable` | Boolean |  | Müşteriye yansıtılabilir | 30 |
| `Billable to Customer` | Code | 20 | Yansıtılacak müşteri | 31 |
| `Expense Location` | Code | 20 | Masraf yeri | 32 |
| `Starting Date and Time` | DateTime |  | Başlangıç zamanı | 33 |
| `Ending Date and Time` | DateTime |  | Bitiş zamanı | 34 |
| `Non-Refundable Amount` | Decimal |  | Geri ödenmeyecek tutar | 35 |
| `Starting Point` | Text | 2048 | Başlangıç noktası | 36 |
| `Ending Point` | Text | 2048 | Bitiş noktası | 37 |
| `Non-Refundable Amount (LCY)` | Decimal |  | Geri ödenmeyecek tutar, yerel para biriminde | 38 |
| `Reimbursable Amount` | Decimal |  | Geri ödenecek tutar | 39 |
| `Reimbursable Amount (LCY)` | Decimal |  | Geri ödenecek tutar, yerel para biriminde | 40 |
| `VAT Amount (LCY)` | Decimal |  | KDV tutarı, yerel para biriminde | 41 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 42 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 43 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 44 |
| `Expense Currency Factor` | Decimal |  | Masrafın kur çarpanı | 45 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 46 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 47 |
| `Expense Time` | Time |  | Masraf saati | 48 |
| `Itemized Amount` | Decimal |  | Dökümü yapılan tutar; FlowField, SQL'de yok, kaynağı Expense Report Line Item | 49 |
| `Mileage` | Decimal |  | Kat edilen yol | 50 |
| `Round Trip` | Boolean |  | Gidiş dönüş | 67 |
| `Vehicle Type` | Code | 20 | Araç türü | 68 |
| `Credit Card Feed No.` | Integer |  | Kredi kartı hareketi numarası | 51 |
| `Corporate Card Id` | Code | 50 | Şirket kartı kimliği | 107 |
| `Applied Rule Id` | Guid |  | Uygulanan kural | 52 |
| `Amount without VAT (LCY)` | Decimal |  | KDV hariç tutar, yerel para biriminde | 53 |
| `Expense Detail Required` | Enum |  | Ayrıntı zorunlu (0 Yok, 1 Döküm, 2 Katılımcılar, 3 Harcırah, 4 Yol) | 54 |
| `Rule Violations` | Boolean |  | Kural ihlali sayısı; FlowField, SQL'de yok, kaynağı Expense Report Rule Violation | 55 |
| `Job No.` | Code | 20 | Proje numarası | 56 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 57 |
| `VAT %` | Decimal |  | KDV oranı (%) | 58 |
| `VAT Difference` | Decimal |  | KDV farkı | 59 |
| `Calculated VAT Amount` | Decimal |  | Hesaplanan KDV tutarı | 60 |
| `Expense Vendor No.` | Code | 20 | Masraf satıcısı numarası | 62 |
| `Refundable Amount` | Decimal |  | Geri ödenebilir tutar | 65 |
| `Refundable Amount (LCY)` | Decimal |  | Geri ödenebilir tutar, yerel para biriminde | 66 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Expense Ext. Doc. No.` | Code | 30 | Fiş veya fatura numarası | 81 |
| `Merchant Registration No.` | Text | 50 | İşletmenin sicil numarası | 85 |
| `Merchant VAT Registration No.` | Text | 20 | İşletmenin vergi numarası | 86 |
| `Created By Exp. User Id` | Guid |  | Oluşturan masraf kullanıcısı | 90 |
| `Modified By Exp. User Id` | Guid |  | Değiştiren masraf kullanıcısı | 91 |
| `User Confirmed` | Boolean |  | Kullanıcı onayladı | 92 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 100 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 101 |
| `Policies Evaluated At` | DateTime |  | Kuralların denetlendiği zaman | 102 |
| `Policy Eval Version` | Integer |  | Kural denetiminin sürümü | 103 |
| `Evaluated Policy Version` | Integer |  | Denetlenen kural sürümü | 104 |
| `Has Policy Violation` | Boolean |  | Kural ihlali var; FlowField, SQL'de yok, kaynağı Expense Policy Evaluation | 105 |
| `No Receipt Type` | Enum |  | Fişsiz masrafın türü (0 boş, 1 Fiş kayıp, 2 Fiş gerekmiyor) | 200 |
| `No Receipt Reason` | Text | 250 | Fiş olmama nedeni | 201 |
| `No Receipt Declaration ID` | Guid |  | Fişsiz masraf beyanı numarası | 202 |
| `Compliance Status` | Enum |  | Kurallara uygunluk durumu (0 Denetlenmedi, 1 Uygun, 2 Uygun değil) | 204 |
| `No Receipt Generated At` | DateTime |  | Beyanın oluşturulma zamanı | 206 |
| `No Receipt Generated By` | Code | 50 | Beyanı oluşturan | 207 |
| `Start Time Zone` | Text | 180 | Başlangıç saat dilimi | 208 |
| `End Time Zone` | Text | 180 | Bitiş saat dilimi | 209 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Document No.` | [`Expense Report Header`](#expense-report-header) | No. ile eşleşir |
| `Expense Category` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Expense Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Account No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Account Type = boş iken |
| `Account No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Account Type = Resource iken |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Account Type = Fixed Asset iken |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Account Type = Item iken |
| `Account No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Account Type = Charge (Item) iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Payment Method Code` | [`Expense Payment Method`](#expense-payment-method) | Code ile eşleşir |
| `Posted Purch. Invoice No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Billable to Customer` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Expense Location` | [`Expense Location`](#expense-location) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Vehicle Type` | [`Expense Vehicle Type`](#expense-vehicle-type) | Code ile eşleşir |
| `Corporate Card Id` | [`EA Corp Card`](#ea-corp-card) | Card Id ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Expense Vendor No.` | [`Expense Vendor`](#expense-vendor) | No. ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |

## Expense Report Line Item

Masraf raporu satırının dökümü

> Tablo numarası 6911. SQL adı: `[ŞİRKET ADI$Expense Report Line Item$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Report No.`, `Expense Report Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Report No.` | Code | 20 | Masraf raporu numarası | 1 |
| `Expense Report Line No.` | Integer |  | Masraf raporu satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Expense No.` | Code | 20 | Masraf numarası | 5 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 6 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Start Date` | Date |  | Başlangıç tarihi | 9 |
| `Quantity` | Decimal |  | Miktar | 10 |
| `Daily Rate` | Decimal |  | Günlük tutar | 11 |
| `Amount` | Decimal |  | Tutar | 12 |
| `Refundable` | Boolean |  | Geri ödenebilir | 13 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | No. ile eşleşir |
| `Expense Report Line No.` | [`Expense Report Line`](#expense-report-line) | Line No. ile eşleşir; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Expense Report Line VAT Spec.

Masraf raporu satırının KDV dökümü

> Tablo numarası 6922. SQL adı: `[ŞİRKET ADI$Expense Report Line VAT Spec_$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Document No.`, `Document Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document No.` | Code | 20 | Belge numarası | 1 |
| `Document Line No.` | Integer |  | Belge satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `VAT %` | Decimal |  | KDV oranı (%) | 10 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 11 |
| `VAT Amount` | Decimal |  | KDV tutarı | 12 |
| `Amount` | Decimal |  | Tutar | 13 |
| `VAT Difference` | Decimal |  | KDV farkı | 14 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 15 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 16 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 20 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 21 |
| `VAT Amount (LCY)` | Decimal |  | KDV tutarı, yerel para biriminde | 24 |
| `VAT Base Amount (LCY)` | Decimal |  | KDV matrahı, yerel para biriminde | 25 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 26 |
| `Expense Category` | Code | 20 | Masraf kategorisi | 27 |
| `Expense Subcategory` | Code | 20 | Masraf alt kategorisi | 28 |
| `Reclaimable` | Boolean |  | KDV geri alınabilir | 30 |
| `Reclaim %` | Decimal |  | Geri alınacak KDV oranı (%) | 31 |
| `Reclaim Reason` | Text | 250 | KDV geri alma nedeni | 32 |
| `Reclaim Approved` | Boolean |  | KDV geri alma onaylandı; kaldırılacak | 33 |
| `Reclaim Approved By` | Code | 50 | KDV geri almayı onaylayan | 34 |
| `Reclaim Approved At` | DateTime |  | KDV geri alma onay zamanı | 35 |
| `Reclaim Justification` | Blob |  | KDV geri alma gerekçesi | 36 |
| `Reclaim VAT Amount` | Decimal |  | Geri alınacak KDV tutarı | 37 |
| `Reclaim VAT Amount (LCY)` | Decimal |  | Geri alınacak KDV tutarı, yerel para biriminde | 38 |
| `Source` | Enum |  | Kaynak (0 Yapay zekâ aracısı, 1 Elle, 2 Elle değiştirildi) | 40 |
| `Source Spec Line No.` | Integer |  | Kaynak döküm satırı numarası | 41 |
| `Confidence` | Decimal |  | Okuma güveni | 42 |
| `Reclaim Status` | Enum |  | KDV geri alma durumu (0 Bekliyor, 1 Onaylandı, 2 Reddedildi) | 43 |
| `VAT Base Amount (RCY)` | Decimal |  | KDV matrahı, geri ödeme para biriminde | 50 |
| `VAT Amount (RCY)` | Decimal |  | KDV tutarı, geri ödeme para biriminde | 51 |
| `Amount (RCY)` | Decimal |  | Tutar, geri ödeme para biriminde | 52 |
| `Reclaim VAT Amount (RCY)` | Decimal |  | Geri alınacak KDV tutarı, geri ödeme para biriminde | 53 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Expense Report Header`](#expense-report-header) | No. ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Expense Category` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Expense Subcategory` | [`Expense Subcategory`](#expense-subcategory) | Code ile eşleşir; Expense Category Code = Expense Category |

## Expense Report Line Particip.

Masraf raporu satırının katılımcıları

> Tablo numarası 6908. SQL adı: `[ŞİRKET ADI$Expense Report Line Particip_$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Report No.`, `Expense Report Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Report No.` | Code | 20 | Masraf raporu numarası | 1 |
| `Expense Report Line No.` | Integer |  | Masraf raporu satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Expense No.` | Code | 20 | Masraf numarası | 5 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 6 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 7 |
| `Participant Type` | Enum |  | Katılımcı türü (0 Çalışan, 1 Dış) | 8 |
| `Participant Employee No.` | Code | 20 | Katılımcının çalışan numarası | 9 |
| `Participant Name` | Text | 100 | Katılımcının adı | 10 |
| `Participant Organization` | Text | 100 | Katılımcının kurumu | 11 |
| `Participant Country/Region` | Code | 10 | Katılımcının ülkesi | 12 |
| `Participant Title` | Text | 30 | Katılımcının unvanı | 13 |
| `Participant Email` | Text | 80 | Katılımcının e-postası | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | No. ile eşleşir |
| `Expense Report Line No.` | [`Expense Report Line`](#expense-report-line) | Line No. ile eşleşir; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Participant Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Participant Type = Employee iken |
| `Participant Country/Region` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Expense Report Line Per Diem

Masraf raporu satırının harcırah günleri

> Tablo numarası 6909. SQL adı: `[ŞİRKET ADI$Expense Report Line Per Diem$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Report No.`, `Expense Report Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Report No.` | Code | 20 | Masraf raporu numarası | 1 |
| `Expense Report Line No.` | Integer |  | Masraf raporu satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Expense No.` | Code | 20 | Masraf numarası | 5 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 6 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 7 |
| `Expense Location` | Code | 30 | Masraf yeri | 8 |
| `Description` | Text | 100 | Açıklama | 9 |
| `Date` | Date |  | Tarih | 10 |
| `Breakfast` | Boolean |  | Kahvaltı verildi | 11 |
| `Lunch` | Boolean |  | Öğle yemeği verildi | 12 |
| `Dinner` | Boolean |  | Akşam yemeği verildi | 13 |
| `Per Diem Amount` | Decimal |  | Harcırah tutarı | 14 |
| `Original Per Diem Amount` | Decimal |  | İlk harcırah tutarı | 15 |
| `Breakfast Reduction Percent` | Decimal |  | Kahvaltı kesintisi (%) | 16 |
| `Lunch Reduction Percent` | Decimal |  | Öğle yemeği kesintisi (%) | 17 |
| `Dinner Reduction Percent` | Decimal |  | Akşam yemeği kesintisi (%) | 18 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | No. ile eşleşir |
| `Expense Report Line No.` | [`Expense Report Line`](#expense-report-line) | Line No. ile eşleşir; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |

## Expense Report Comment Line

Masraf raporu yorumları

> Tablo numarası 6901. SQL adı: `[ŞİRKET ADI$Expense Report Comment Line$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Document Type`, `No.`, `Document Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Masraf raporu, 1 Kaydedilmiş masraf raporu) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Comment` | Text | 80 | Yorum | 5 |
| `Document Line No.` | Integer |  | Belge satır numarası | 6 |

## Expense Report Rule Violation

Masraf raporunun kural ihlalleri

> Tablo numarası 6910. SQL adı: `[ŞİRKET ADI$Expense Report Rule Violation$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Report No.`, `Report Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Report No.` | Code | 20 | Masraf raporu numarası | 1 |
| `Report Line No.` | Integer |  | Rapor satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Description` | Text | 500 | Açıklama | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Report No.` | [`Expense Report Header`](#expense-report-header) | No. ile eşleşir |

## Exp. Report Change Log Entry

Masraf raporunda yapılan değişiklikler

> Tablo numarası 6944. SQL adı: `[ŞİRKET ADI$Exp_ Report Change Log Entry$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | BigInteger |  | Kayıt numarası | 1 |
| `Source Table ID` | Integer |  | Kaynak tablo numarası | 2 |
| `Source Record System ID` | Guid |  | Kaynak kaydın SystemId değeri | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Document Line No.` | Integer |  | Belge satır numarası | 5 |
| `Expense No.` | Code | 20 | Masraf numarası | 6 |
| `Table ID` | Integer |  | Tablo numarası | 7 |
| `Field No.` | Integer |  | Alan numarası | 8 |
| `Field Caption` | Text | 80 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 9 |
| `Old Value` | Text | 2048 | Eski değer | 10 |
| `New Value` | Text | 2048 | Yeni değer | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Record System ID` | [`Expense Report Header`](#expense-report-header) | SystemId ile eşleşir; Source Table ID = Database :: Expense Report Header iken |
| `Source Record System ID` | [`Posted Expense Report Header`](#posted-expense-report-header) | SystemId ile eşleşir; Source Table ID = Database :: Posted Expense Report Header iken |

## Posted Expense Report Header

Kaydedilmiş masraf raporu başlıkları

> Tablo numarası 6915. SQL adı: `[ŞİRKET ADI$Posted Expense Report Header$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası | 2 |
| `Expense User Name` | Text | 100 | Masraf kullanıcısının adı | 3 |
| `Expense Report Date` | Date |  | Masraf raporu tarihi | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Posted Expense Report Line | 10 |
| `Non-Refundable Amount (LCY)` | Decimal |  | Geri ödenmeyecek tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Posted Expense Report Line | 12 |
| `Reimbursable Amount` | Decimal |  | Geri ödenecek tutar; FlowField, SQL'de yok, kaynağı Posted Expense Report Line | 13 |
| `Reimbursable Amount (LCY)` | Decimal |  | Geri ödenecek tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Posted Expense Report Line | 14 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 15 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 16 |
| `Employee Posting Group` | Code | 20 | Çalışan muhasebe grubu | 17 |
| `Language Code` | Code | 10 | Dil kodu | 18 |
| `Comment` | Boolean |  | Yorum var mı | 19 |
| `Reason Code` | Code | 10 | Neden kodu | 20 |
| `No. Series` | Code | 20 | Numara serisi | 21 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 22 |
| `Status` | Enum |  | Durum (0 Açık, 1 Onay bekliyor, 2 Serbest bırakıldı, 3 Onaylandı, 4 Reddedildi, 5 Ödemeye işlendi, 6 Tamamlandı, 7 Ara onaylı) | 23 |
| `Anti-Corruption Attestation` | Boolean |  | Yolsuzlukla mücadele beyanı | 24 |
| `Anti-Corruption Description` | Text | 100 | Yolsuzlukla mücadele açıklaması | 25 |
| `Corrected` | Boolean |  | Düzeltildi | 26 |
| `Responsibility Center` | Code | 20 | Sorumluluk merkezi | 27 |
| `Reimbursement Currency Code` | Code | 10 | Geri ödeme para birimi kodu | 28 |
| `Corrected Document No.` | Code | 20 | Düzeltilen belge numarası | 29 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 30 |
| `VAT Amount (LCY)` | Decimal |  | KDV tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Posted Expense Report Line | 31 |
| `Amount without VAT (LCY)` | Decimal |  | KDV hariç tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Posted Expense Report Line | 32 |
| `Refundable Amount (LCY)` | Decimal |  | Geri ödenebilir tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Posted Expense Report Line | 33 |
| `Refundable Amount` | Decimal |  | Geri ödenebilir tutar; FlowField, SQL'de yok, kaynağı Posted Expense Report Line | 34 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 40 |
| `Submission DateTime` | DateTime |  | Onaya gönderme zamanı | 42 |
| `Approved/Rejected DateTime` | DateTime |  | Onay veya ret zamanı | 43 |
| `Approved/Rejected By` | Code | 50 | Onaylayan veya reddeden | 44 |
| `Approver Expense User No.` | Code | 20 | Onaylayacak masraf kullanıcısı numarası | 45 |
| `Approver Expense User ID` | Code | 50 | Onaylayacak masraf kullanıcısı | 46 |
| `Created By` | Code | 50 | Oluşturan kullanıcı | 47 |
| `Reimbursement Currency Factor` | Decimal |  | Geri ödeme kur çarpanı | 50 |
| `Created By Exp. User Id` | Guid |  | Oluşturan masraf kullanıcısı | 58 |
| `Modified By Exp. User Id` | Guid |  | Değiştiren masraf kullanıcısı | 59 |
| `Canceled` | Boolean |  | İptal edildi | 92 |
| `Approved Reclaim VAT (LCY)` | Decimal |  | Geri alınması onaylanan KDV, yerel para biriminde; FlowField, SQL'de yok, kaynağı Posted Exp. Rep. Line VAT Spec | 93 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 100 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Employee Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Reimbursement Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Approved/Rejected By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Approver Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Approver Expense User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Created By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |

## Posted Expense Report Line

Kaydedilmiş masraf raporu satırları

> Tablo numarası 6916. SQL adı: `[ŞİRKET ADI$Posted Expense Report Line$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası | 1 |
| `Expense No.` | Code | 20 | Masraf numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Expense Category` | Code | 20 | Masraf kategorisi | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Justification` | Text | 100 | Gerekçe | 7 |
| `Additional Information` | Text | 100 | Ek bilgi | 8 |
| `Expense Date` | Date |  | Masraf tarihi | 9 |
| `Expense Currency Code` | Code | 10 | Masrafın para birimi kodu | 10 |
| `Amount` | Decimal |  | Tutar | 11 |
| `VAT Liable` | Boolean |  | KDV'ye tabi | 12 |
| `Amount without VAT` | Decimal |  | KDV hariç tutar | 13 |
| `VAT Amount` | Decimal |  | KDV tutarı | 14 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 15 |
| `Merchant Name` | Text | 100 | İşletme (satıcı) adı | 16 |
| `Reimbursement Type` | Enum |  | Geri ödeme türü (0 boş, 1 Şirket ödedi, 2 Çalışan ödedi, 3 Şirket kartı) | 17 |
| `Receipt Attached` | Boolean |  | Fişi ekli | 18 |
| `Receipt Entry` | Integer |  | Fişin kayıt numarası | 19 |
| `Account Type` | Enum |  | Hesap türü (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Banka hesabı) | 20 |
| `Account No.` | Code | 20 | Hesap numarası | 21 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 22 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 23 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 24 |
| `Refundable` | Boolean |  | Geri ödenebilir | 25 |
| `Purchase Invoice` | Boolean |  | Satınalma faturasında | 26 |
| `Posted Purch. Invoice No.` | Code | 20 | Kaydedilmiş alış faturası numarası | 27 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 28 |
| `Posted Date` | Date |  | Kaydedilme tarihi | 29 |
| `Billable` | Boolean |  | Müşteriye yansıtılabilir | 30 |
| `Billable to Customer` | Code | 20 | Yansıtılacak müşteri | 31 |
| `Expense Location` | Code | 20 | Masraf yeri | 32 |
| `Starting Date and Time` | DateTime |  | Başlangıç zamanı | 33 |
| `Ending Date and Time` | DateTime |  | Bitiş zamanı | 34 |
| `Non-Refundable Amount` | Decimal |  | Geri ödenmeyecek tutar | 35 |
| `Starting Point` | Text | 2048 | Başlangıç noktası | 36 |
| `Ending Point` | Text | 2048 | Bitiş noktası | 37 |
| `Non-Refundable Amount (LCY)` | Decimal |  | Geri ödenmeyecek tutar, yerel para biriminde | 38 |
| `Reimbursable Amount` | Decimal |  | Geri ödenecek tutar | 39 |
| `Reimbursable Amount (LCY)` | Decimal |  | Geri ödenecek tutar, yerel para biriminde | 40 |
| `VAT Amount (LCY)` | Decimal |  | KDV tutarı, yerel para biriminde | 41 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 42 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 43 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 44 |
| `Expense Currency Factor` | Decimal |  | Masrafın kur çarpanı | 45 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 46 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 47 |
| `Expense Time` | Time |  | Masraf saati | 48 |
| `Itemized Amount` | Decimal |  | Dökümü yapılan tutar; FlowField, SQL'de yok, kaynağı Posted Exp. Rep. Line Item | 49 |
| `Mileage` | Decimal |  | Kat edilen yol | 50 |
| `Round Trip` | Boolean |  | Gidiş dönüş | 67 |
| `Vehicle Type` | Code | 20 | Araç türü | 68 |
| `Credit Card Feed No.` | Integer |  | Kredi kartı hareketi numarası | 51 |
| `Corporate Card Id` | Code | 50 | Şirket kartı kimliği | 107 |
| `Card Payable Account No.` | Code | 20 | Kart borcu hesabı | 108 |
| `Card Liability Amount` | Decimal |  | Kart borcu tutarı | 109 |
| `Card Liability Amount (LCY)` | Decimal |  | Kart borcu tutarı, yerel para biriminde | 110 |
| `Card Liability Currency Code` | Code | 10 | Kart borcu para birimi | 111 |
| `Card Liability Currency Factor` | Decimal |  | Kart borcu kur çarpanı | 112 |
| `Applied Rule Id` | Guid |  | Uygulanan kural | 52 |
| `Amount without VAT (LCY)` | Decimal |  | KDV hariç tutar, yerel para biriminde | 53 |
| `Expense Detail Required` | Enum |  | Ayrıntı zorunlu (0 Yok, 1 Döküm, 2 Katılımcılar, 3 Harcırah, 4 Yol) | 54 |
| `Job No.` | Code | 20 | Proje numarası | 56 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 57 |
| `VAT %` | Decimal |  | KDV oranı (%) | 58 |
| `VAT Difference` | Decimal |  | KDV farkı | 59 |
| `Calculated VAT Amount` | Decimal |  | Hesaplanan KDV tutarı | 60 |
| `Refundable Amount` | Decimal |  | Geri ödenebilir tutar | 65 |
| `Refundable Amount (LCY)` | Decimal |  | Geri ödenebilir tutar, yerel para biriminde | 66 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 77 |
| `Expense Ext. Doc. No.` | Code | 30 | Fiş veya fatura numarası | 81 |
| `Merchant Registration No.` | Text | 50 | İşletmenin sicil numarası | 85 |
| `Merchant VAT Registration No.` | Text | 20 | İşletmenin vergi numarası | 86 |
| `Created By Exp. User Id` | Guid |  | Oluşturan masraf kullanıcısı | 90 |
| `Modified By Exp. User Id` | Guid |  | Değiştiren masraf kullanıcısı | 91 |
| `Canceled` | Boolean |  | İptal edildi; kaldırılacak | 92 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 100 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 101 |
| `Policies Evaluated At` | DateTime |  | Kuralların denetlendiği zaman | 102 |
| `Policy Status At Posting` | Enum |  | Kayıt anındaki kural durumu (0 Denetlenmedi, 1 İşaretlendi, 2 Sorun yok, 3 Yeniden denetlenmeli, 4 Kural yok) | 106 |
| `No Receipt Type` | Enum |  | Fişsiz masrafın türü (0 boş, 1 Fiş kayıp, 2 Fiş gerekmiyor) | 200 |
| `No Receipt Reason` | Text | 250 | Fiş olmama nedeni | 201 |
| `No Receipt Declaration ID` | Guid |  | Fişsiz masraf beyanı numarası | 202 |
| `No Receipt Decl. Current` | Boolean |  | Fişsiz masraf beyanı güncel | 203 |
| `Compliance Status` | Enum |  | Kurallara uygunluk durumu (0 Denetlenmedi, 1 Uygun, 2 Uygun değil) | 204 |
| `Compliance Reason` | Text | 250 | Uygunluk açıklaması | 205 |
| `No Receipt Generated At` | DateTime |  | Beyanın oluşturulma zamanı | 206 |
| `No Receipt Generated By` | Code | 50 | Beyanı oluşturan | 207 |
| `Start Time Zone` | Text | 180 | Başlangıç saat dilimi | 208 |
| `End Time Zone` | Text | 180 | Bitiş saat dilimi | 209 |
| `Is Canceled` | Boolean |  | İptal edildi | 999 |
| `Job Ledger Entry No.` | Integer |  | Proje hareketi numarası | 1000 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Document No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | No. ile eşleşir |
| `Expense Category` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Expense Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Account No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Account Type = boş iken |
| `Account No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Account Type = Resource iken |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Account Type = Fixed Asset iken |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Account Type = Item iken |
| `Account No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Account Type = Charge (Item) iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Payment Method Code` | [`Expense Payment Method`](#expense-payment-method) | Code ile eşleşir |
| `Posted Purch. Invoice No.` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | No. ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Billable to Customer` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Expense Location` | [`Expense Location`](#expense-location) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Vehicle Type` | [`Expense Vehicle Type`](#expense-vehicle-type) | Code ile eşleşir |
| `Corporate Card Id` | [`EA Corp Card`](#ea-corp-card) | Card Id ile eşleşir |
| `Card Payable Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Card Liability Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |
| `Job Ledger Entry No.` | [`Job Ledger Entry`](12-proje-kaynak.md#job-ledger-entry) | Entry No. ile eşleşir |

## Posted Exp. Rep. Line Item

Kaydedilmiş masraf satırının dökümü

> Tablo numarası 6919. SQL adı: `[ŞİRKET ADI$Posted Exp_ Rep_ Line Item$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Report No.`, `Expense Report Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Report No.` | Code | 20 | Masraf raporu numarası | 1 |
| `Expense Report Line No.` | Integer |  | Masraf raporu satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Expense No.` | Code | 20 | Masraf numarası | 5 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 6 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Start Date` | Date |  | Başlangıç tarihi | 9 |
| `Quantity` | Decimal |  | Miktar | 10 |
| `Daily Rate` | Decimal |  | Günlük tutar | 11 |
| `Amount` | Decimal |  | Tutar | 12 |
| `Refundable` | Boolean |  | Geri ödenebilir | 13 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | No. ile eşleşir |
| `Expense Report Line No.` | [`Posted Expense Report Line`](#posted-expense-report-line) | Line No. ile eşleşir; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Posted Exp. Rep. Line VAT Spec

Kaydedilmiş masraf satırının KDV dökümü

> Tablo numarası 6934. SQL adı: `[ŞİRKET ADI$Posted Exp_ Rep_ Line VAT Spec$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Report No.`, `Expense Report Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Report No.` | Code | 20 | Masraf raporu numarası | 1 |
| `Expense Report Line No.` | Integer |  | Masraf raporu satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `VAT %` | Decimal |  | KDV oranı (%) | 10 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 11 |
| `VAT Amount` | Decimal |  | KDV tutarı | 12 |
| `Amount` | Decimal |  | Tutar | 13 |
| `VAT Difference` | Decimal |  | KDV farkı | 14 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 15 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 16 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 20 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 21 |
| `VAT Amount (LCY)` | Decimal |  | KDV tutarı, yerel para biriminde | 24 |
| `VAT Base Amount (LCY)` | Decimal |  | KDV matrahı, yerel para biriminde | 25 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 26 |
| `Expense Category` | Code | 20 | Masraf kategorisi | 27 |
| `Expense Subcategory` | Code | 20 | Masraf alt kategorisi | 28 |
| `Reclaimable` | Boolean |  | KDV geri alınabilir | 30 |
| `Reclaim %` | Decimal |  | Geri alınacak KDV oranı (%) | 31 |
| `Reclaim Reason` | Text | 250 | KDV geri alma nedeni | 32 |
| `Reclaim Approved` | Boolean |  | KDV geri alma onaylandı; kaldırılacak | 33 |
| `Reclaim Approved By` | Code | 50 | KDV geri almayı onaylayan | 34 |
| `Reclaim Approved At` | DateTime |  | KDV geri alma onay zamanı | 35 |
| `Reclaim Justification` | Blob |  | KDV geri alma gerekçesi | 36 |
| `Reclaim VAT Amount` | Decimal |  | Geri alınacak KDV tutarı | 37 |
| `Reclaim VAT Amount (LCY)` | Decimal |  | Geri alınacak KDV tutarı, yerel para biriminde | 38 |
| `Source` | Enum |  | Kaynak (0 Yapay zekâ aracısı, 1 Elle, 2 Elle değiştirildi) | 40 |
| `Source Spec Line No.` | Integer |  | Kaynak döküm satırı numarası | 41 |
| `Confidence` | Decimal |  | Okuma güveni | 42 |
| `Reclaim Status` | Enum |  | KDV geri alma durumu (0 Bekliyor, 1 Onaylandı, 2 Reddedildi) | 43 |
| `VAT Base Amount (RCY)` | Decimal |  | KDV matrahı, geri ödeme para biriminde | 50 |
| `VAT Amount (RCY)` | Decimal |  | KDV tutarı, geri ödeme para biriminde | 51 |
| `Amount (RCY)` | Decimal |  | Tutar, geri ödeme para biriminde | 52 |
| `Reclaim VAT Amount (RCY)` | Decimal |  | Geri alınacak KDV tutarı, geri ödeme para biriminde | 53 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | No. ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Expense Category` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Expense Subcategory` | [`Expense Subcategory`](#expense-subcategory) | Code ile eşleşir; Expense Category Code = Expense Category |

## Posted Exp. Rep. Line Particip

Kaydedilmiş masraf satırının katılımcıları

> Tablo numarası 6917. SQL adı: `[ŞİRKET ADI$Posted Exp_ Rep_ Line Particip$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Report No.`, `Expense Report Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Report No.` | Code | 20 | Masraf raporu numarası | 1 |
| `Expense Report Line No.` | Integer |  | Masraf raporu satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Expense No.` | Code | 20 | Masraf numarası | 5 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 6 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 7 |
| `Participant Type` | Enum |  | Katılımcı türü (0 Çalışan, 1 Dış) | 8 |
| `Participant Employee No.` | Code | 20 | Katılımcının çalışan numarası | 9 |
| `Participant Name` | Text | 100 | Katılımcının adı | 10 |
| `Participant Organization` | Text | 100 | Katılımcının kurumu | 11 |
| `Participant Country/Region` | Code | 10 | Katılımcının ülkesi | 12 |
| `Participant Title` | Text | 30 | Katılımcının unvanı | 13 |
| `Participant Email` | Text | 80 | Katılımcının e-postası | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | No. ile eşleşir |
| `Expense Report Line No.` | [`Posted Expense Report Line`](#posted-expense-report-line) | Line No. ile eşleşir; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Participant Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Participant Type = Employee iken |

## Posted Exp. Rep. Line Per Diem

Kaydedilmiş masraf satırının harcırah günleri

> Tablo numarası 6920. SQL adı: `[ŞİRKET ADI$Posted Exp_ Rep_ Line Per Diem$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Report No.`, `Expense Report Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Report No.` | Code | 20 | Masraf raporu numarası | 1 |
| `Expense Report Line No.` | Integer |  | Masraf raporu satır numarası | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Expense No.` | Code | 20 | Masraf numarası | 5 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 6 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 7 |
| `Expense Location` | Code | 30 | Masraf yeri | 8 |
| `Description` | Text | 100 | Açıklama | 9 |
| `Date` | Date |  | Tarih | 10 |
| `Breakfast` | Boolean |  | Kahvaltı verildi | 11 |
| `Lunch` | Boolean |  | Öğle yemeği verildi | 12 |
| `Dinner` | Boolean |  | Akşam yemeği verildi | 13 |
| `Per Diem Amount` | Decimal |  | Harcırah tutarı | 14 |
| `Original Per Diem Amount` | Decimal |  | İlk harcırah tutarı | 15 |
| `Breakfast Reduction Percent` | Decimal |  | Kahvaltı kesintisi (%) | 16 |
| `Lunch Reduction Percent` | Decimal |  | Öğle yemeği kesintisi (%) | 17 |
| `Dinner Reduction Percent` | Decimal |  | Akşam yemeği kesintisi (%) | 18 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | No. ile eşleşir |
| `Expense Report Line No.` | [`Posted Expense Report Line`](#posted-expense-report-line) | Line No. ile eşleşir; Document No. = Expense Report No. |
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |

## Posted Exp. Policy Evaluation

Kaydedilmiş masrafın kural denetimi sonuçları

> Tablo numarası 7105. SQL adı: `[ŞİRKET ADI$Posted Exp_ Policy Evaluation$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Subject Type`, `Subject System Id`, `Policy System Id`, `Subject Version`, `Policy Version`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Subject System Id` | Guid |  | Denetlenen kaydın SystemId değeri | 1 |
| `Policy System Id` | Guid |  | Kuralın SystemId değeri | 2 |
| `Subject Version` | Integer |  | Denetlenen kaydın sürümü | 3 |
| `Policy Version` | Integer |  | Kuralın sürümü | 4 |
| `Subject Type` | Enum |  | Denetlenen kaydın türü | 5 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 6 |
| `Reason` | Text | 2048 | Neden | 7 |
| `Policy Text` | Text | 2048 | Kural metni | 8 |
| `Evaluated At` | DateTime |  | Denetim zamanı | 9 |
| `Compliant` | Boolean |  | Kurala uygun | 10 |
| `Is Current` | Boolean |  | Güncel sonuç; FlowField, SQL'de yok, kaynağı Expense Policy | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Policy System Id` | [`Expense Policy`](#expense-policy) | SystemId ile eşleşir |

## Expense Ledger Entry

Masraf hareketleri

> Tablo numarası 6912. SQL adı: `[ŞİRKET ADI$Expense Ledger Entry$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası | 2 |
| `Employee No.` | Code | 20 | Çalışan numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Amount` | Decimal |  | Tutar | 13 |
| `Original Amt. (LCY)` | Decimal |  | İlk tutar, yerel para biriminde | 15 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 17 |
| `Expense Category` | Code | 20 | Masraf kategorisi | 18 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu | 19 |
| `Employee Posting Group` | Code | 20 | Çalışan muhasebe grubu | 22 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 23 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 24 |
| `User ID` | Code | 50 | Kullanıcı | 27 |
| `Source Code` | Code | 10 | Kaynak kodu | 28 |
| `Non-Refundable Amount` | Decimal |  | Geri ödenmeyecek tutar | 37 |
| `Non-Refundable Amount (LCY)` | Decimal |  | Geri ödenmeyecek tutar, yerel para biriminde | 38 |
| `Reimbursable Amount` | Decimal |  | Geri ödenecek tutar | 39 |
| `Reimbursable Amount (LCY)` | Decimal |  | Geri ödenecek tutar, yerel para biriminde | 40 |
| `Refundable Amount` | Decimal |  | Geri ödenebilir tutar | 41 |
| `Refundable Amount (LCY)` | Decimal |  | Geri ödenebilir tutar, yerel para biriminde | 42 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 48 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 49 |
| `Reason Code` | Code | 10 | Neden kodu | 50 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 53 |
| `No. Series` | Code | 20 | Numara serisi | 64 |
| `Original Amount` | Decimal |  | İlk tutar | 75 |
| `Document Line No.` | Integer |  | Belge satır numarası | 80 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 87 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 88 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 89 |
| `Job No.` | Code | 20 | Proje numarası | 90 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 91 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 172 |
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
| `Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Expense Category` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Employee Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Reversed by Entry No.` | [`Expense Ledger Entry`](#expense-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Expense Ledger Entry`](#expense-ledger-entry) | Entry No. ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Payment Method Code` | [`Expense Payment Method`](#expense-payment-method) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Expense User

Masraf girebilen kullanıcılar

> Tablo numarası 6923. SQL adı: `[ŞİRKET ADI$Expense User$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Employee No.` | Code | 20 | Çalışan numarası | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `E-mail` | Text | 80 | E-posta | 4 |
| `Job Title` | Text | 30 | Görev unvanı | 5 |
| `Expense Team Code` | Code | 20 | Masraf ekibi kodu | 9 |
| `Team Manager` | Boolean |  | Ekip yöneticisi | 10 |
| `Entra Id` | Guid |  | Microsoft Entra kimliği | 15 |
| `Can Approve` | Boolean |  | Onay verebilir | 20 |
| `Is a System User` | Boolean |  | Program kullanıcısı; FlowField, SQL'de yok, kaynağı User | 30 |
| `Resource No.` | Code | 20 | Kaynak numarası; FlowField, SQL'de yok, kaynağı Employee | 40 |
| `User Id For Approvals` | Code | 50 | Onayda kullanılan kullanıcı | 21 |
| `Employee Status` | Enum |  | Çalışanın durumu (0 Etkin, 1 Etkin değil, 2 İşten çıktı); FlowField, SQL'de yok, kaynağı Employee | 22 |
| `Approver No.` | Code | 20 | Onaylayanın numarası; FlowField, SQL'de yok, kaynağı Expense Approval Setup | 23 |
| `Approver Name` | Text | 100 | Onaylayanın adı; FlowField, SQL'de yok, kaynağı Expense User | 24 |
| `No. Series` | Code | 20 | Numara serisi | 53 |
| `Welcome Email Sent` | Boolean |  | Karşılama e-postası gönderildi; kaldırılacak | 54 |
| `Welcome Email Sent At` | DateTime |  | Karşılama e-postasının zamanı | 55 |
| `Welcome Email Status` | Option |  | Karşılama e-postasının durumu | 56 |
| `Welcome Correlation Id` | Guid |  | Karşılama e-postasının izleme kimliği | 57 |
| `Approval Limit (LCY)` | Integer |  | Onay limiti, yerel para biriminde | 60 |
| `Unlimited Approval` | Boolean |  | Sınırsız onay | 61 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `Expense Team Code` | [`Expense Team`](#expense-team) | Code ile eşleşir |
| `User Id For Approvals` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Traveler

Seyahat edenler

> Tablo numarası 6938. SQL adı: `[ŞİRKET ADI$Traveler$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Spend Request No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası | 4 |
| `Expense User Name` | Text | 100 | Masraf kullanıcısının adı | 5 |
| `Employee No.` | Code | 20 | Çalışan numarası; FlowField, SQL'de yok, kaynağı Expense User | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Spend Request No.` | [`Spend Request`](01-finans.md#spend-request) | No. ile eşleşir |
| `Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |

## Expense Team

Masraf ekipleri

> Tablo numarası 6931. SQL adı: `[ŞİRKET ADI$Expense Team$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Number Of Team Members` | Integer |  | Ekip üyesi sayısı; FlowField, SQL'de yok, kaynağı Expense User | 3 |

## Expense Category

Masraf kategorileri

> Tablo numarası 6921. SQL adı: `[ŞİRKET ADI$Expense Category$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 3 |
| `Attachment Enforcement` | Enum |  | Fiş ekleme zorunluluğu (0 boş, 1 Uyarı, 2 Hata, 3 Sınırın altında gerekmez) | 4 |
| `Default Payment Method` | Code | 10 | Varsayılan ödeme yöntemi | 5 |
| `Prepayment-Cash Advance` | Boolean |  | Ön ödeme veya nakit avans | 6 |
| `Inactive` | Boolean |  | Etkin değil | 7 |
| `Expense Group` | Code | 20 | Masraf grubu | 8 |
| `Refundable` | Boolean |  | Geri ödenebilir | 9 |
| `Reimbursement Type` | Enum |  | Geri ödeme türü (0 boş, 1 Şirket ödedi, 2 Çalışan ödedi, 3 Şirket kartı) | 10 |
| `Expense Detail Required` | Enum |  | Ayrıntı zorunlu (0 Yok, 1 Döküm, 2 Katılımcılar, 3 Harcırah, 4 Yol) | 11 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 15 |
| `Default VAT %` | Decimal |  | Varsayılan KDV oranı (%) | 16 |
| `Default VAT Reclaim %` | Decimal |  | Varsayılan KDV geri alma oranı (%) | 17 |
| `Amount Limit for No Receipt` | Decimal |  | Fişsiz masraf için üst sınır | 18 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Posting Group` | [`Expense Posting Group`](#expense-posting-group) | Code ile eşleşir |
| `Default Payment Method` | [`Expense Payment Method`](#expense-payment-method) | Code ile eşleşir |
| `Expense Group` | [`Expense Group`](#expense-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |

## Expense Subcategory

Masraf alt kategorileri

> Tablo numarası 6929. SQL adı: `[ŞİRKET ADI$Expense Subcategory$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Category Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Inactive` | Boolean |  | Etkin değil | 4 |
| `Refundable` | Boolean |  | Geri ödenebilir | 5 |
| `Expense Description Mandatory` | Boolean |  | Masraf açıklaması zorunlu | 6 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 15 |
| `Default VAT %` | Decimal |  | Varsayılan KDV oranı (%) | 16 |
| `Default VAT Reclaim %` | Decimal |  | Varsayılan KDV geri alma oranı (%) | 17 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |

## Expense Group

Masraf grupları

> Tablo numarası 6924. SQL adı: `[ŞİRKET ADI$Expense Group$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 50 | Açıklama | 2 |

## Expense Location

Masraf yerleri (harcırah için)

> Tablo numarası 6925. SQL adı: `[ŞİRKET ADI$Expense Location$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 3 |
| `City` | Text | 30 | İl/ilçe | 4 |
| `County` | Text | 30 | Bölge/eyalet | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |

## Expense Posting Group

Masraf muhasebe grupları

> Tablo numarası 6928. SQL adı: `[ŞİRKET ADI$Expense Posting Group$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Refundable Debit Account` | Code | 20 | Geri ödenen masrafın borç hesabı | 2 |
| `Non-Refundable Debit Account` | Code | 20 | Geri ödenmeyen masrafın borç hesabı | 3 |
| `Prepayment Credit Account` | Code | 20 | Ön ödemenin alacak hesabı | 4 |
| `Debit Rounding Account` | Code | 20 | Yuvarlama borç hesabı | 5 |
| `Credit Rounding Account` | Code | 20 | Yuvarlama alacak hesabı | 6 |
| `Description` | Text | 100 | Açıklama | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Refundable Debit Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Non-Refundable Debit Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Prepayment Credit Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Debit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Credit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Expense Payment Method

Masraf ödeme yöntemleri

> Tablo numarası 6913. SQL adı: `[ŞİRKET ADI$Expense Payment Method$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Reimbursement Type` | Enum |  | Geri ödeme türü (0 boş, 1 Şirket ödedi, 2 Çalışan ödedi, 3 Şirket kartı) | 3 |

## Expense Vehicle Type

Yol masrafı araç türleri

> Tablo numarası 7108. SQL adı: `[ŞİRKET ADI$Expense Vehicle Type$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Mileage Rate Setup

Araç türüne göre yol ücretleri

> Tablo numarası 6939. SQL adı: `[ŞİRKET ADI$Mileage Rate Setup$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 2 |
| `Rate` | Decimal |  | Birim yol ücreti | 3 |
| `Starting Date` | Date |  | Başlangıç tarihi | 4 |
| `Ending Date` | Date |  | Bitiş tarihi | 5 |
| `Vehicle Type` | Code | 20 | Araç türü | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Vehicle Type` | [`Expense Vehicle Type`](#expense-vehicle-type) | Code ile eşleşir |

## Expense Policy

Yazıyla tanımlanan masraf kuralları

> Tablo numarası 7092. SQL adı: `[ŞİRKET ADI$Expense Policy$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Subject Type`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Subject Type` | Enum |  | Denetlenen kaydın türü | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 10 |
| `Description` | Text | 50 | Açıklama | 11 |
| `Policy Text` | Text | 2048 | Kural metni | 12 |
| `Enabled` | Boolean |  | Etkin | 20 |
| `Version` | Integer |  | Sürüm | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |

## Expense Rule Header

Masraf kuralları (limit, zorunlu bilgi)

> Tablo numarası 6927. SQL adı: `[ŞİRKET ADI$Expense Rule Header$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Category Code`, `Expense Location`, `Effective Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 1 |
| `Expense Location` | Code | 20 | Masraf yeri | 2 |
| `Effective Date` | Date |  | Yürürlük tarihi | 3 |
| `Justification Required` | Enum |  | Gerekçe zorunlu (0 Yok, 1 Her zaman, 2 Koşula aykırıysa) | 30 |
| `Required Specific Merchant` | Boolean |  | Belirli işletme zorunlu | 40 |
| `Specific Merchant Name` | Text | 100 | Zorunlu işletmenin adı | 41 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 60 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 61 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Expense Location` | [`Expense Location`](#expense-location) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Expense Rule Condition

Masraf kuralının koşulları

> Tablo numarası 6926. SQL adı: `[ŞİRKET ADI$Expense Rule Condition$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense Category Code`, `Expense Location`, `Effective Date`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu | 1 |
| `Expense Location` | Code | 20 | Masraf yeri | 2 |
| `Effective Date` | Date |  | Yürürlük tarihi | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Condition Type` | Enum |  | Koşulun düzeyi (0 Yok, 1 Sabit tutar, 2 En çok tutar, 3 En az tutar, 4 En azından gerekçe gerekir, 5 Günlük tutar) | 10 |
| `Value` | Decimal |  | Değer | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Category Code` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `Expense Location` | [`Expense Location`](#expense-location) | No. ile eşleşir |

## Expense Approval Setup

Masraf onaylayanları

> Tablo numarası 6932. SQL adı: `[ŞİRKET ADI$Expense Approval Setup$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Expense User No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası | 1 |
| `Entra Id` | Guid |  | Microsoft Entra kimliği | 2 |
| `Approver No.` | Code | 20 | Onaylayanın numarası | 3 |
| `Expense User Name` | Text | 100 | Masraf kullanıcısının adı; FlowField, SQL'de yok, kaynağı Expense User | 4 |
| `Approver Name` | Text | 100 | Onaylayanın adı; FlowField, SQL'de yok, kaynağı Expense User | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Approver No.` | [`Expense User`](#expense-user) | No. ile eşleşir |

## Expense Alternate Approver

Yedek onaylayanlar

> Tablo numarası 6940. SQL adı: `[ŞİRKET ADI$Expense Alternate Approver$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Primary Approver No.`, `Alternate Approver No.`, `Effective Start Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Approver No.` | Code | 20 | Asıl onaylayanın numarası | 1 |
| `Alternate Approver No.` | Code | 20 | Yedek onaylayan numarası | 2 |
| `Effective Start Date` | Date |  | Geçerlilik başlangıcı | 3 |
| `Effective End Date` | Date |  | Geçerlilik bitişi | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Primary Approver No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Alternate Approver No.` | [`Expense User`](#expense-user) | No. ile eşleşir |

## Expense Agent Setup

Masraf yönetimi kurulumu (tek satır)

> Tablo numarası 6930. SQL adı: `[ŞİRKET ADI$Expense Agent Setup$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

> Tablodaki 85 alandan öne çıkan 66 alan listelenir.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Expense Reports Nos.` | Code | 20 | Masraf raporu numara serisi | 2 |
| `Posted Expense Reports Nos.` | Code | 20 | Kaydedilmiş masraf raporu numara serisi | 3 |
| `Expense Nos.` | Code | 20 | Masraf numara serisi | 4 |
| `Use Rules` | Boolean |  | Masraf kurallarını kullan | 5 |
| `Enable Agent` | Boolean |  | Yapay zekâ aracısı açık | 6 |
| `Exchange Rate for Expenses` | Enum |  | Masraflarda kullanılacak kur (0 Masraf tarihi, 1 Kayıt tarihi) | 7 |
| `Do Not Allow Exp. Older Than` | DateFormula |  | Kabul edilen en eski masraf | 8 |
| `If Exp. Is Older Than Allowed` | Enum |  | Eski masrafta yapılacak işlem (0 boş, 1 Uyarı, 2 Gerekçe, 3 Hata) | 9 |
| `Allow Prepayment-Cash Advance` | Boolean |  | Ön ödeme ve nakit avansa izin ver | 10 |
| `Allow Grp. of Trans. in Report` | Boolean |  | Raporda işlem gruplamaya izin ver | 11 |
| `Exp. Report Rounding Precision` | Decimal |  | Masraf raporu yuvarlama hassasiyeti; kaldırılacak | 12 |
| `Expense Report Rounding Type` | Enum |  | Masraf raporu yuvarlama türü (0 En yakın, 1 Yukarı, 2 Aşağı); kaldırılacak | 13 |
| `Check Category/SubCat. Usage` | Boolean |  | Silmeden önce kategori kullanımını denetle | 14 |
| `Create Exp. Rep. Automatically` | Boolean |  | Masraf raporunu kendiliğinden oluştur | 15 |
| `When to Create Expense Reports` | Enum |  | Raporun oluşturulma zamanı (0 boş, 1 Günlük, 2 Haftalık, 3 Aylık, 4 Özel) | 16 |
| `Custom Report Creation Formula` | DateFormula |  | Özel rapor oluşturma formülü | 17 |
| `Communication Channel` | Enum |  | İletişim kanalı (0 E-posta, 1 Teams) | 18 |
| `System Communication Channel` | Text | 100 | Sistem iletileri için iletişim kanalı | 19 |
| `Approval Reminder After` | DateFormula |  | Onay hatırlatma süresi | 20 |
| `Standard Rate of Mileage` | Decimal |  | Standart yol ücreti | 21 |
| `Full Per-Diem Calculation` | Enum |  | Tam harcırah hesaplama yöntemi (0 Yok, 1 Tam takvim günü, 2 24 saatlik süre, 3 Geceleme) | 22 |
| `Per Diem Rounding Precision` | Decimal |  | Harcırah yuvarlama hassasiyeti; kaldırılacak | 23 |
| `Minimum Hours for Per Diem` | Decimal |  | Harcırah için en az saat | 24 |
| `Partial Day Rules` | Enum |  | Yarım gün kuralı (0 Tam tutarın sabit yüzdesi, 1 Hak edilen saate göre) | 25 |
| `Reduction for Breakfast %` | Decimal |  | Kahvaltı kesintisi (%) | 26 |
| `Reduction for Lunch %` | Decimal |  | Öğle yemeği kesintisi (%) | 27 |
| `Reduction for Dinner %` | Decimal |  | Akşam yemeği kesintisi (%) | 28 |
| `Enable Anti-Corp. Statement` | Boolean |  | Yolsuzlukla mücadele beyanı istenir | 30 |
| `Evaluate Policies` | Boolean |  | Kuralları denetle | 31 |
| `Submitter-run Evaluation` | Boolean |  | Gönderen de kural denetimi çalıştırabilir | 32 |
| `Expense User Nos.` | Code | 20 | Masraf kullanıcısı numara serisi | 34 |
| `Expense Vendor Nos.` | Code | 20 | Masraf satıcısı numara serisi | 35 |
| `Min Hours for Partial Per Diem` | Decimal |  | Yarım gün harcırahı için en az saat | 37 |
| `Percentage For Partial Day` | Decimal |  | Yarım gün harcırah oranı (%) | 38 |
| `Receipt No. Mandatory` | Boolean |  | Fiş numarası zorunlu | 39 |
| `Merchant Name Mandatory` | Boolean |  | İşletme adı zorunlu | 40 |
| `Default Mileage UOM` | Code | 10 | Varsayılan yol ölçü birimi | 41 |
| `Only Shortest Route` | Boolean |  | Yalnızca en kısa yolu kabul et | 42 |
| `Partial Day Rounding Precision` | Decimal |  | Yarım gün yuvarlama hassasiyeti | 43 |
| `User Security ID` | Guid |  | Kullanıcının güvenlik numarası (GUID) | 52 |
| `Email Account ID` | Guid |  | E-posta hesabı kimliği | 53 |
| `Email Connector` | Enum |  | E-posta bağlayıcısı | 54 |
| `Email Address` | Text | 250 | E-posta adresi | 60 |
| `Email Folder` | Text | 2048 | E-posta klasörü | 61 |
| `Email Folder Id` | Text | 2048 | E-posta klasörü kimliği | 62 |
| `Enable Approval Workflow` | Boolean |  | Onay iş akışı açık | 80 |
| `Expense Report Grouping` | Enum |  | Masrafların rapora gruplanma biçimi | 83 |
| `Enable Approval Notif.` | Boolean |  | Onay bildirimi açık | 88 |
| `Enable Email with Receipts` | Boolean |  | E-postayla fiş almaya izin ver | 89 |
| `Noreply Email Address` | Text | 250 | Bildirimlerin gönderildiği adres | 98 |
| `Default Approver No.` | Code | 20 | Varsayılan onaylayanın numarası | 100 |
| `Default Approver Name` | Text | 100 | Varsayılan onaylayanın adı; FlowField, SQL'de yok, kaynağı Expense User | 101 |
| `Create Emp. for Expense Users` | Boolean |  | Masraf kullanıcısı için çalışan kartı oluştur | 102 |
| `Default VAT Bus. Posting Group` | Code | 20 | Varsayılan KDV iş muhasebe grubu | 103 |
| `Allow VAT Reclaim` | Boolean |  | KDV geri almaya izin ver | 104 |
| `Allow No Receipt` | Boolean |  | Fişsiz masrafa izin ver | 106 |
| `Enable Project Fields` | Boolean |  | Proje alanları açık | 120 |
| `Project Visibility` | Enum |  | Kullanıcının görebildiği projeler (0 Atanmış projeler, 1 Bütün projeler) | 121 |
| `Corp Card Create Mode` | Enum |  | Kart işleminden masraf oluşturma biçimi (0 Kendiliğinden taslak, 1 Elle bağlama) | 123 |
| `Corp Card Date Match Window` | Integer |  | Kart eşleştirmede tarih aralığı (gün) | 124 |
| `Corp Card Amount Tolerance` | Decimal |  | Kart eşleştirmede tutar toleransı | 125 |
| `Corp Card Auto Create Draft` | Boolean |  | Kart işleminden taslak masraf oluştur | 126 |
| `Corp Card Default Provider` | Code | 20 | Varsayılan kart sağlayıcısı | 127 |
| `Require Corporate Card` | Boolean |  | Şirket kartı zorunlu | 128 |
| `Allow Interim Approvers` | Boolean |  | Ara onaylayana izin ver | 129 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Reports Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Expense Reports Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Expense Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Expense User Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Expense Vendor Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Default Mileage UOM` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Default Approver No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Default VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Corp Card Default Provider` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Code ile eşleşir |

## EA Corp Card

Şirket kredi kartları

> Tablo numarası 7421. SQL adı: `[ŞİRKET ADI$EA Corp Card$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Card Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Card Id` | Code | 50 | Kart kimliği | 1 |
| `Provider Code` | Code | 20 | Kart sağlayıcısı kodu | 2 |
| `External Card Ref` | Code | 50 | Sağlayıcıdaki kart referansı | 3 |
| `Masked Card No.` | Text | 30 | Maskelenmiş kart numarası | 4 |
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası | 5 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 6 |
| `Blocked` | Boolean |  | Bloke | 7 |
| `Valid From` | Date |  | Geçerlilik başlangıcı | 8 |
| `Valid To` | Date |  | Geçerlilik bitişi | 9 |
| `Provider Short Name` | Text | 4 | Sağlayıcının kısa adı; FlowField, SQL'de yok, kaynağı EA Corp Card Provider | 11 |
| `Expense User Full Name` | Text | 100 | Kart sahibinin tam adı; FlowField, SQL'de yok, kaynağı Expense User | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `No. Series` | Code | 20 | Numara serisi | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Provider Code` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Code ile eşleşir |
| `Expense User No.` | [`Expense User`](#expense-user) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## EA Corp Card Provider

Kart sağlayıcıları (bankalar)

> Tablo numarası 7426. SQL adı: `[ŞİRKET ADI$EA Corp Card Provider$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Enabled` | Boolean |  | Etkin | 3 |
| `Feed Type` | Enum |  | Veri alma yolu (0 Veri değişimi, 2 CSV, 4 XML) | 4 |
| `Data Exch Def Code` | Code | 20 | Veri alışverişi tanımı kodu | 6 |
| `Data Exch Map Code` | Code | 20 | Veri alışverişi eşleme kodu | 7 |
| `Import Frequency (Min)` | Integer |  | İçe alma sıklığı (dakika) | 10 |
| `Last Import DT` | DateTime |  | Son içe alma zamanı | 11 |
| `Last Statement Entry No.` | Integer |  | Son ekstre kayıt numarası | 12 |
| `Corp Card Bank Account No.` | Code | 20 | Şirket kartının banka hesabı | 16 |
| `Payment Bank Account No.` | Code | 20 | Ödeme yapılan banka hesabı | 17 |
| `Short Name` | Text | 4 | Kısa ad | 18 |
| `No. of Identification Digits` | Enum |  | Kartı tanıtan hane sayısı | 19 |
| `Corp Card ID No. Series` | Code | 20 | Şirket kartı numara serisi | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch Def Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |
| `Corp Card Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir |
| `Payment Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir |
| `Corp Card ID No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## EA Corp Card Statement

İçe alınan kart ekstreleri

> Tablo numarası 7422. SQL adı: `[ŞİRKET ADI$EA Corp Card Statement$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Statement Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Statement Entry No.` | Integer |  | Ekstre kayıt numarası | 1 |
| `Provider Code` | Code | 20 | Kart sağlayıcısı kodu | 2 |
| `Started DT` | DateTime |  | Başlama zamanı | 3 |
| `Ended DT` | DateTime |  | Bitiş zamanı | 4 |
| `Source Ref` | Text | 100 | Kaynak referansı | 5 |
| `Status` | Enum |  | Durum (0 İçe aktarılıyor, 1 İçe aktarıldı, 2 Başarısız, 3 Doğrulandı, 4 Kapandı, 5 Mutabakat gerekiyor) | 6 |
| `Imported` | Integer |  | İçe alınan sayısı | 7 |
| `Rejected` | Integer |  | Reddedilen sayısı | 8 |
| `Duplicates` | Integer |  | Yinelenen sayısı | 9 |
| `Exceptions` | Integer |  | Sorunlu işlem sayısı | 10 |
| `Data Exch Entry No.` | Integer |  | Veri alışverişi kayıt numarası | 11 |
| `Imported Transactions` | Integer |  | İçe alınan işlem sayısı; FlowField, SQL'de yok, kaynağı EA Corp Card Trans | 12 |
| `Source File Name` | Text | 250 | Kaynak dosyanın adı | 13 |
| `Source Payload Hash` | Text | 64 | Kaynak dosyanın özet değeri | 14 |
| `Statement No.` | Code | 50 | Ekstre numarası | 15 |
| `Statement Date` | Date |  | Ekstre tarihi | 16 |
| `Period Start Date` | Date |  | Dönem başlangıcı | 17 |
| `Period End Date` | Date |  | Dönem bitişi | 18 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 19 |
| `Statement Total` | Decimal |  | Ekstre toplamı | 20 |
| `Transaction Total` | Decimal |  | İşlemlerin toplamı; FlowField, SQL'de yok, kaynağı EA Corp Card Trans | 21 |
| `Matched Transactions` | Integer |  | Eşleşen işlem sayısı; FlowField, SQL'de yok, kaynağı EA Corp Card Trans | 22 |
| `Settlement Entry No.` | Integer |  | Ödeme kaydı numarası; FlowField, SQL'de yok, kaynağı EA Corp Card Settlement Line | 23 |
| `Reconciled Transactions` | Integer |  | Mutabık işlem sayısı | 24 |
| `Reconciled Amount` | Decimal |  | Mutabık tutar | 25 |
| `Closed At` | DateTime |  | Kapanma zamanı | 26 |
| `Closed By User ID` | Code | 50 | Kapatan kullanıcı | 27 |
| `Prev. Reconciled Transactions` | Integer |  | Önceki mutabık işlem sayısı | 28 |
| `Prev. Reconciled Amount` | Decimal |  | Önceki mutabık tutar | 29 |
| `Previous Closed At` | DateTime |  | Önceki kapanma zamanı | 30 |
| `Previous Closed By User ID` | Code | 50 | Önceki kapatan kullanıcı | 31 |
| `Reconciliation Invalidated At` | DateTime |  | Mutabakatın geçersiz kalma zamanı | 32 |
| `Reconciliation Invalidated By` | Code | 50 | Mutabakatı geçersiz kılan | 33 |
| `Recon. Invalidation Reason` | Text | 250 | Mutabakatın geçersiz kalma nedeni | 34 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Provider Code` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Code ile eşleşir |
| `Data Exch Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Entry No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## EA Corp Card Trans

Kart işlemleri

> Tablo numarası 7428. SQL adı: `[ŞİRKET ADI$EA Corp Card Trans$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Statement Entry No.` | Integer |  | Ekstre kayıt numarası | 2 |
| `Provider Code` | Code | 20 | Kart sağlayıcısı kodu | 3 |
| `Card Id` | Code | 50 | Kart kimliği | 4 |
| `Provider Trans Id` | Code | 100 | Sağlayıcının işlem numarası | 5 |
| `Trans Date` | Date |  | İşlem tarihi | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Amount` | Decimal |  | Tutar | 8 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 9 |
| `Merchant Raw` | Text | 100 | İşletmenin ekstredeki adı | 10 |
| `Merchant Norm` | Text | 100 | İşletmenin sadeleştirilmiş adı | 11 |
| `MCC` | Code | 4 | İşletme kategorisi kodu (MCC) | 12 |
| `Country` | Code | 10 | Ülke | 13 |
| `Status` | Enum |  | Durum (0 İçe aktarıldı, 1 Eşleşti, 2 Taslak oluştu, 3 Gönderildi, 4 Kaydedildi, 5 Reddedildi, 6 İstisna) | 14 |
| `Match Type` | Enum |  | Eşleşme türü (0 Yok, 1 Çalışan, 2 Giderler, 3 Mal girişi, 4 Tam) | 15 |
| `Match Score` | Decimal |  | Eşleşme puanı | 16 |
| `Expense No.` | Code | 20 | Masraf numarası | 17 |
| `Reject Reason` | Text | 250 | Ret nedeni | 18 |
| `Source Payload Hash` | Text | 100 | Kaynak dosyanın özet değeri | 19 |
| `Posted Expense Report No.` | Code | 20 | Kaydedilmiş masraf raporu numarası | 23 |
| `Provider Statement No.` | Code | 50 | Sağlayıcının ekstre numarası; FlowField, SQL'de yok, kaynağı EA Corp Card Statement | 24 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 25 |
| `Card Last 4` | Code | 4 | Kartın son 4 hanesi | 26 |
| `Expense Match No.` | Code | 20 | Eşleşen masraf numarası | 27 |
| `Liability Bank Entry No.` | Integer |  | Borç kaydının banka hareketi | 28 |
| `Liability Transaction No.` | Integer |  | Borç kaydının işlem numarası | 29 |
| `Liability Reversal Trans. No.` | Integer |  | Borç ters kaydının işlem numarası | 30 |
| `Card Identification Digits` | Code | 6 | Kartı tanıtan haneler | 31 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Statement Entry No.` | [`EA Corp Card Statement`](#ea-corp-card-statement) | Statement Entry No. ile eşleşir |
| `Provider Code` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Code ile eşleşir |
| `Card Id` | [`EA Corp Card`](#ea-corp-card) | Card Id ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `MCC` | [`EA Corp Card MCC Map`](#ea-corp-card-mcc-map) | MCC ile eşleşir |
| `Country` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Expense No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Posted Expense Report No.` | [`Posted Expense Report Header`](#posted-expense-report-header) | No. ile eşleşir |
| `Expense Match No.` | [`Expense`](#expense) | No. ile eşleşir |
| `Liability Bank Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Entry No. ile eşleşir |

## EA Corp Card Trans Detail

Kart işlemlerinin dökümü

> Tablo numarası 7429. SQL adı: `[ŞİRKET ADI$EA Corp Card Trans Detail$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Trans Entry No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Trans Entry No.` | Integer |  | Kart işlemi kayıt numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Quantity` | Decimal |  | Miktar | 4 |
| `Unit Cost` | Decimal |  | Birim maliyet | 5 |
| `VAT Amount` | Decimal |  | KDV tutarı | 6 |
| `Tax Amount` | Decimal |  | Vergi tutarı | 7 |
| `Tax Code` | Code | 20 | Vergi kodu | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Trans Entry No.` | [`EA Corp Card Trans`](#ea-corp-card-trans) | Entry No. ile eşleşir |

## EA Corp Card Settlement

Kart borcunun ödenmesi

> Tablo numarası 7430. SQL adı: `[ŞİRKET ADI$EA Corp Card Settlement$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Settlement Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Settlement Entry No.` | Integer |  | Ödeme kaydı numarası | 1 |
| `Provider Code` | Code | 20 | Kart sağlayıcısı kodu | 2 |
| `Settlement No.` | Code | 50 | Ödeme numarası | 3 |
| `Settlement Date` | Date |  | Ödeme tarihi | 4 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 5 |
| `Settlement Amount` | Decimal |  | Ödeme tutarı | 6 |
| `Corp Card Bank Account No.` | Code | 20 | Şirket kartının banka hesabı | 7 |
| `Payment Bank Account No.` | Code | 20 | Ödeme yapılan banka hesabı | 8 |
| `Status` | Enum |  | Durum (0 Açık, 1 Kayda hazır, 2 Kaydedildi, 3 Ters kaydedildi) | 9 |
| `Statement Total` | Decimal |  | Ekstre toplamı; FlowField, SQL'de yok, kaynağı EA Corp Card Settlement Line | 10 |
| `Statement Count` | Integer |  | Ekstre sayısı; FlowField, SQL'de yok, kaynağı EA Corp Card Settlement Line | 11 |
| `Posted Document No.` | Code | 20 | Kaydedilmiş belge numarası | 12 |
| `Posted Date` | Date |  | Kaydedilme tarihi | 13 |
| `Corp Card Bank Acc. Entry No.` | Integer |  | Kart hesabının banka hareketi | 14 |
| `Payment Bank Acc. Entry No.` | Integer |  | Ödeme hesabının banka hareketi | 15 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 16 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 17 |
| `Reversal Reason` | Text | 250 | Ters kayıt nedeni | 18 |
| `Reversal Transaction No.` | Integer |  | Ters kaydın işlem numarası | 19 |
| `Reversal G/L Register No.` | Integer |  | Ters kaydın muhasebe defteri numarası | 20 |
| `Corp Card Reversal Entry No.` | Integer |  | Kart hesabı ters kayıt numarası | 21 |
| `Payment Reversal Entry No.` | Integer |  | Ödeme hesabı ters kayıt numarası | 22 |
| `Reversed At` | DateTime |  | Ters kayıt zamanı | 23 |
| `Reversed By User ID` | Code | 50 | Ters kaydı yapan kullanıcı | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Provider Code` | [`EA Corp Card Provider`](#ea-corp-card-provider) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Corp Card Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir |
| `Payment Bank Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir |
| `Corp Card Bank Acc. Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Entry No. ile eşleşir |
| `Payment Bank Acc. Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Entry No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |
| `Reversal G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |
| `Corp Card Reversal Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Entry No. ile eşleşir |
| `Payment Reversal Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Entry No. ile eşleşir |

## EA Corp Card Settlement Line

Kart ödemesinin kapattığı ekstreler

> Tablo numarası 7431. SQL adı: `[ŞİRKET ADI$EA Corp Card Settlement Line$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Settlement Entry No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Settlement Entry No.` | Integer |  | Ödeme kaydı numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Statement Entry No.` | Integer |  | Ekstre kayıt numarası | 3 |
| `Statement No.` | Code | 50 | Ekstre numarası | 4 |
| `Statement Date` | Date |  | Ekstre tarihi | 5 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 6 |
| `Statement Amount` | Decimal |  | Ekstre tutarı | 7 |
| `Inactive` | Boolean |  | Etkin değil | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Settlement Entry No.` | [`EA Corp Card Settlement`](#ea-corp-card-settlement) | Settlement Entry No. ile eşleşir |
| `Statement Entry No.` | [`EA Corp Card Statement`](#ea-corp-card-statement) | Statement Entry No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## EA Corp Card Exception

Kart işlemlerindeki sorunlar

> Tablo numarası 7423. SQL adı: `[ŞİRKET ADI$EA Corp Card Exception$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Statement Entry No.` | Integer |  | Ekstre kayıt numarası | 2 |
| `Trans Entry No.` | Integer |  | Kart işlemi kayıt numarası | 3 |
| `Exception Type` | Enum |  | Sorunun türü (0 Kart bulunamadı, 1 Çalışan bulunamadı, 2 Mükerrer bulundu, 3 Eşleme eksik, 4 Doğrulama, 5 Bağlantı, 6 Aktarım sonrası işleme) | 4 |
| `Message` | Text | 250 | İleti | 5 |
| `Resolved` | Boolean |  | Çözüldü | 6 |
| `Resolved By` | Code | 50 | Çözen kullanıcı | 7 |
| `Resolved DT` | DateTime |  | Çözülme zamanı | 8 |
| `Created DT` | DateTime |  | Oluşturma zamanı | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Statement Entry No.` | [`EA Corp Card Statement`](#ea-corp-card-statement) | Statement Entry No. ile eşleşir |
| `Trans Entry No.` | [`EA Corp Card Trans`](#ea-corp-card-trans) | Entry No. ile eşleşir |

## EA Corp Card MCC Map

İşletme kategorisi kodu ile masraf kategorisi eşlemesi

> Tablo numarası 7424. SQL adı: `[ŞİRKET ADI$EA Corp Card MCC Map$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `MCC`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `MCC` | Code | 4 | İşletme kategorisi kodu (MCC) | 1 |
| `Expense Category` | Code | 20 | Masraf kategorisi | 2 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 3 |
| `Blocked` | Boolean |  | Bloke | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Active` | Boolean |  | Etkin | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Category` | [`Expense Category`](#expense-category) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |

## EA Corp Card Merchant Rule

İşletme adına göre masraf kategorisi kuralları

> Tablo numarası 7425. SQL adı: `[ŞİRKET ADI$EA Corp Card Merchant Rule$66efe10c-8033-403b-a86d-77c0887178ba]` (Expense Agent uygulaması).

**Birincil anahtar:** `Rule Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Rule Id` | Integer |  | Kural numarası | 1 |
| `Pattern` | Text | 100 | İşletme adında aranan metin | 2 |
| `Normalized Name` | Text | 100 | Sadeleştirilmiş işletme adı | 3 |
| `Expense Category` | Code | 20 | Masraf kategorisi | 4 |
| `Priority` | Integer |  | Öncelik | 5 |
| `Active` | Boolean |  | Etkin | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Expense Category` | [`Expense Category`](#expense-category) | Code ile eşleşir |
