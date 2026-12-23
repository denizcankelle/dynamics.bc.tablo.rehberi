# Maliyet Muhasebesi ve Nakit Akışı Modülü

[← Ana sayfa](../README.md) · 23 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Cost Type`](#cost-type) | Maliyet türleri planı | 34 |
| [`Cost Center`](#cost-center) | Maliyet merkezleri | 17 |
| [`Cost Object`](#cost-object) | Maliyet nesneleri | 14 |
| [`Cost Entry`](#cost-entry) | Maliyet hareketleri | 24 |
| [`Cost Register`](#cost-register) | Maliyet kayıt defteri | 17 |
| [`Cost Journal Line`](#cost-journal-line) | Kaydedilmemiş maliyet günlüğü satırları | 28 |
| [`Cost Journal Batch`](#cost-journal-batch) | Maliyet günlüğü grupları | 9 |
| [`Cost Journal Template`](#cost-journal-template) | Maliyet günlüğü şablonları | 6 |
| [`Cost Allocation Source`](#cost-allocation-source) | Maliyet dağıtımının kaynağı | 15 |
| [`Cost Allocation Target`](#cost-allocation-target) | Maliyet dağıtımının hedefleri | 22 |
| [`Cost Budget Name`](#cost-budget-name) | Maliyet bütçesi başlıkları | 2 |
| [`Cost Budget Entry`](#cost-budget-entry) | Maliyet bütçesi kayıtları | 17 |
| [`Cost Accounting Setup`](#cost-accounting-setup) | Maliyet muhasebesi kurulumu (tek satır) | 11 |
| [`Cash Flow Account`](#cash-flow-account) | Nakit akışı hesapları | 19 |
| [`Cash Flow Forecast`](#cash-flow-forecast) | Nakit akışı tahmini başlıkları | 23 |
| [`Cash Flow Forecast Entry`](#cash-flow-forecast-entry) | Nakit akışı tahmini kayıtları | 28 |
| [`Cash Flow Worksheet Line`](#cash-flow-worksheet-line) | Nakit akışı çalışma sayfası satırları | 22 |
| [`Cash Flow Manual Revenue`](#cash-flow-manual-revenue) | Elle girilen nakit girişleri | 9 |
| [`Cash Flow Manual Expense`](#cash-flow-manual-expense) | Elle girilen nakit çıkışları | 9 |
| [`Cash Flow Setup`](#cash-flow-setup) | Nakit akışı kurulumu (tek satır) | 28 |
| [`Cost Budget Register`](#cost-budget-register) | Maliyet bütçesi kayıt defteri | 16 |
| [`Cash Flow Account Comment`](#cash-flow-account-comment) | Nakit akışı hesaplarının yorumları | 6 |
| [`Cash Flow Report Selection`](#cash-flow-report-selection) | Nakit akışında kullanılacak raporlar | 3 |

## Cost Type

Maliyet türleri planı

> Tablo numarası 1103. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Type]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Search Name` | Code | 100 | Arama adı | 3 |
| `Type` | Enum |  | Tür (0 Maliyet türü, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 4 |
| `Cost Center Code` | Code | 20 | Maliyet merkezi kodu | 6 |
| `Cost Object Code` | Code | 20 | Maliyet nesnesi kodu | 7 |
| `Combine Entries` | Option |  | Kayıtları birleştir (0 Yok, 1 Gün, 2 Ay) | 10 |
| `Blocked` | Boolean |  | Bloke | 13 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 17 |
| `Blank Line` | Boolean |  | Boş satır | 18 |
| `Indentation` | Integer |  | Girinti düzeyi | 19 |
| `Comment` | Text | 50 | Yorum | 20 |
| `Cost Classification` | Option |  | Maliyet sınıfı (0 boş, 1 Sabit, 2 Değişken, 3 Basamaklı değişken) | 22 |
| `Fixed Share` | Text | 30 | Sabit pay | 23 |
| `Modified Date` | Date |  | Değişiklik tarihi | 26 |
| `Modified By` | Code | 50 | Değiştiren kullanıcı | 27 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 28 |
| `Cost Center Filter` | Code | 20 | Maliyet merkezi süzgeci; FlowFilter, SQL'de yok | 29 |
| `Cost Object Filter` | Code | 20 | Maliyet nesnesi süzgeci; FlowFilter, SQL'de yok | 30 |
| `Balance at Date` | Decimal |  | Tarih itibarıyla bakiye; FlowField, SQL'de yok, kaynağı Cost Entry | 31 |
| `Net Change` | Decimal |  | Dönem net değişimi; FlowField, SQL'de yok, kaynağı Cost Entry | 32 |
| `Budget Amount` | Decimal |  | Bütçe tutarı; FlowField, SQL'de yok, kaynağı Cost Budget Entry | 33 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 34 |
| `Budget Filter` | Code | 10 | Bütçe süzgeci; FlowFilter, SQL'de yok | 35 |
| `Balance` | Decimal |  | Bakiye; FlowField, SQL'de yok, kaynağı Cost Entry | 36 |
| `Budget at Date` | Decimal |  | Tarih itibarıyla bütçe | 37 |
| `G/L Account Range` | Text | 50 | Ana hesap aralığı | 40 |
| `Debit Amount` | Decimal |  | Borç tutarı; FlowField, SQL'de yok, kaynağı Cost Entry | 47 |
| `Credit Amount` | Decimal |  | Alacak tutarı; FlowField, SQL'de yok, kaynağı Cost Entry | 48 |
| `Balance to Allocate` | Decimal |  | Dağıtılacak bakiye; FlowField, SQL'de yok, kaynağı Cost Entry | 51 |
| `Budget Debit Amount` | Decimal |  | Bütçe borç tutarı; FlowField, SQL'de yok, kaynağı Cost Budget Entry | 60 |
| `Budget Credit Amount` | Decimal |  | Bütçe alacak tutarı; FlowField, SQL'de yok, kaynağı Cost Budget Entry | 72 |
| `Add. Currency Net Change` | Decimal |  | Dönem net değişimi, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı Cost Entry | 73 |
| `Add. Currency Balance at Date` | Decimal |  | Tarih itibarıyla bakiye, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı Cost Entry | 74 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cost Center Code` | [`Cost Center`](#cost-center) | Code ile eşleşir |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Code ile eşleşir |
| `Modified By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Totaling` | [`Cost Type`](#cost-type) | No. ile eşleşir |
| `G/L Account Range` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Cost Center

Maliyet merkezleri

> Tablo numarası 1112. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Center$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Center]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Cost Subtype` | Enum |  | Maliyet alt türü (0 boş, 1 Hizmet maliyet merkezi, 2 Yardımcı maliyet merkezi, 3 Esas maliyet merkezi) | 3 |
| `Cost Type Filter` | Code | 20 | Maliyet türü süzgeci; FlowFilter, SQL'de yok | 4 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5 |
| `Net Change` | Decimal |  | Dönem net değişimi; FlowField, SQL'de yok, kaynağı Cost Entry | 6 |
| `Balance at Date` | Decimal |  | Tarih itibarıyla bakiye; FlowField, SQL'de yok, kaynağı Cost Entry | 7 |
| `Balance to Allocate` | Decimal |  | Dağıtılacak bakiye; FlowField, SQL'de yok, kaynağı Cost Entry | 8 |
| `Responsible Person` | Code | 50 | Sorumlu kişi | 9 |
| `Sorting Order` | Code | 10 | Sıralama değeri | 10 |
| `Comment` | Text | 50 | Yorum | 11 |
| `Line Type` | Option |  | Satır türü (0 Maliyet merkezi, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 12 |
| `Blocked` | Boolean |  | Bloke | 13 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 14 |
| `Blank Line` | Boolean |  | Boş satır | 15 |
| `Indentation` | Integer |  | Girinti düzeyi | 16 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 17 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Responsible Person` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Cost Object

Maliyet nesneleri

> Tablo numarası 1113. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Object$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Object]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Cost Type Filter` | Code | 20 | Maliyet türü süzgeci; FlowFilter, SQL'de yok | 3 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 4 |
| `Net Change` | Decimal |  | Dönem net değişimi; FlowField, SQL'de yok, kaynağı Cost Entry | 5 |
| `Balance at Date` | Decimal |  | Tarih itibarıyla bakiye; FlowField, SQL'de yok, kaynağı Cost Entry | 6 |
| `Sorting Order` | Code | 10 | Sıralama değeri | 7 |
| `Comment` | Text | 50 | Yorum | 8 |
| `Line Type` | Option |  | Satır türü (0 Maliyet nesnesi, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 9 |
| `Blocked` | Boolean |  | Bloke | 10 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 11 |
| `Blank Line` | Boolean |  | Boş satır | 12 |
| `Indentation` | Integer |  | Girinti düzeyi | 13 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 14 |

## Cost Entry

Maliyet hareketleri

> Tablo numarası 1104. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Cost Type No.` | Code | 20 | Maliyet türü numarası | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Amount` | Decimal |  | Tutar | 16 |
| `Debit Amount` | Decimal |  | Borç tutarı | 17 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 18 |
| `Cost Center Code` | Code | 20 | Maliyet merkezi kodu | 20 |
| `Cost Object Code` | Code | 20 | Maliyet nesnesi kodu | 21 |
| `Reason Code` | Code | 10 | Neden kodu | 27 |
| `G/L Account` | Code | 20 | Ana hesap | 28 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 29 |
| `Source Code` | Code | 10 | Kaynak kodu | 30 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 31 |
| `Allocated` | Boolean |  | Dağıtıldı | 32 |
| `Allocated with Journal No.` | Integer |  | Dağıtımın günlük numarası | 33 |
| `User ID` | Code | 50 | Kullanıcı | 40 |
| `Batch Name` | Code | 10 | Grup adı | 41 |
| `Allocation Description` | Text | 80 | Dağıtım açıklaması | 50 |
| `Allocation ID` | Code | 10 | Dağıtım kaynağı numarası | 51 |
| `Additional-Currency Amount` | Decimal |  | Tutar, ek raporlama para biriminde | 68 |
| `Add.-Currency Debit Amount` | Decimal |  | Borç tutarı, ek raporlama para biriminde | 69 |
| `Add.-Currency Credit Amount` | Decimal |  | Alacak tutarı, ek raporlama para biriminde | 70 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cost Type No.` | [`Cost Type`](#cost-type) | No. ile eşleşir |
| `Cost Center Code` | [`Cost Center`](#cost-center) | Code ile eşleşir |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `G/L Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | anahtarla eşleşir |
| `Allocation ID` | [`Cost Allocation Source`](#cost-allocation-source) | ID ile eşleşir |

## Cost Register

Maliyet kayıt defteri

> Tablo numarası 1105. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Register]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Source` | Enum |  | Kaynak (0 Muhasebeden aktarma, 1 Maliyet günlüğü, 2 Dağıtım, 3 Bütçeden aktarma) | 2 |
| `Text` | Text | 30 | Metin | 3 |
| `From G/L Entry No.` | Integer |  | İlk muhasebe kaydı numarası | 4 |
| `To G/L Entry No.` | Integer |  | Son muhasebe kaydı numarası | 5 |
| `From Cost Entry No.` | Integer |  | İlk maliyet hareketi numarası | 6 |
| `To Cost Entry No.` | Integer |  | Son maliyet hareketi numarası | 7 |
| `No. of Entries` | Integer |  | Kayıt sayısı | 8 |
| `Debit Amount` | Decimal |  | Borç tutarı | 15 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 16 |
| `Processed Date` | Date |  | İşlenme tarihi | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Closed` | Boolean |  | Kapandı | 23 |
| `Level` | Integer |  | Düzey | 25 |
| `Posting Time` | Time |  | Kayıt saati | 26 |
| `User ID` | Code | 50 | Kullanıcı | 31 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 32 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `From G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `To G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `From Cost Entry No.` | [`Cost Entry`](#cost-entry) | Entry No. ile eşleşir |
| `To Cost Entry No.` | [`Cost Entry`](#cost-entry) | Entry No. ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Journal Batch Name` | [`Cost Journal Template`](#cost-journal-template) | Name ile eşleşir |

## Cost Journal Line

Kaydedilmemiş maliyet günlüğü satırları

> Tablo numarası 1101. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Journal Line]`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Cost Type No.` | Code | 20 | Maliyet türü numarası | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 9 |
| `Bal. Cost Type No.` | Code | 20 | Karşı maliyet türü numarası | 11 |
| `Amount` | Decimal |  | Tutar | 16 |
| `Balance` | Decimal |  | Bakiye | 17 |
| `Debit Amount` | Decimal |  | Borç tutarı | 18 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 19 |
| `Cost Center Code` | Code | 20 | Maliyet merkezi kodu | 20 |
| `Cost Object Code` | Code | 20 | Maliyet nesnesi kodu | 21 |
| `Bal. Cost Center Code` | Code | 20 | Karşı maliyet merkezi kodu | 22 |
| `Bal. Cost Object Code` | Code | 20 | Karşı maliyet nesnesi kodu | 23 |
| `Reason Code` | Code | 10 | Neden kodu | 27 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 29 |
| `Source Code` | Code | 10 | Kaynak kodu | 30 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 31 |
| `Cost Entry No.` | Integer |  | Maliyet hareketi numarası | 32 |
| `Allocated` | Boolean |  | Dağıtıldı | 33 |
| `Allocation Description` | Text | 80 | Dağıtım açıklaması | 50 |
| `Allocation ID` | Code | 10 | Dağıtım kaynağı numarası | 51 |
| `Additional-Currency Amount` | Decimal |  | Tutar, ek raporlama para biriminde | 68 |
| `Add.-Currency Debit Amount` | Decimal |  | Borç tutarı, ek raporlama para biriminde | 69 |
| `Add.-Currency Credit Amount` | Decimal |  | Alacak tutarı, ek raporlama para biriminde | 70 |
| `Budget Name` | Code | 10 | Bütçe adı | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Cost Journal Template`](#cost-journal-template) | Name ile eşleşir |
| `Cost Type No.` | [`Cost Type`](#cost-type) | No. ile eşleşir |
| `Journal Batch Name` | [`Cost Journal Batch`](#cost-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Bal. Cost Type No.` | [`Cost Type`](#cost-type) | No. ile eşleşir |
| `Cost Center Code` | [`Cost Center`](#cost-center) | Code ile eşleşir |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Code ile eşleşir |
| `Bal. Cost Center Code` | [`Cost Center`](#cost-center) | Code ile eşleşir |
| `Bal. Cost Object Code` | [`Cost Object`](#cost-object) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `G/L Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |

## Cost Journal Batch

Maliyet günlüğü grupları

> Tablo numarası 1102. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Journal Batch]`.

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Reason Code` | Code | 10 | Neden kodu | 4 |
| `Bal. Cost Type No.` | Code | 20 | Karşı maliyet türü numarası | 9 |
| `Bal. Cost Center Code` | Code | 20 | Karşı maliyet merkezi kodu | 10 |
| `Bal. Cost Object Code` | Code | 20 | Karşı maliyet nesnesi kodu | 11 |
| `Delete after Posting` | Boolean |  | Kayıttan sonra sil | 12 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Cost Journal Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Cost Journal Template`](#cost-journal-template) | Name ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Cost Type No.` | [`Cost Type`](#cost-type) | No. ile eşleşir |
| `Bal. Cost Center Code` | [`Cost Center`](#cost-center) | Code ile eşleşir |
| `Bal. Cost Object Code` | [`Cost Object`](#cost-object) | Code ile eşleşir |

## Cost Journal Template

Maliyet günlüğü şablonları

> Tablo numarası 1100. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Journal Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Reason Code` | Code | 10 | Neden kodu | 3 |
| `Source Code` | Code | 10 | Kaynak kodu | 6 |
| `Posting Report ID` | Integer |  | Kayıt raporu numarası | 7 |
| `Posting Report Caption` | Text | 250 | Kayıt raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |

## Cost Allocation Source

Maliyet dağıtımının kaynağı

> Tablo numarası 1106. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Allocation Source$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Allocation Source]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Code | 10 | Kimlik numarası | 1 |
| `Level` | Integer |  | Düzey | 2 |
| `Valid From` | Date |  | Geçerlilik başlangıcı | 3 |
| `Valid To` | Date |  | Geçerlilik bitişi | 4 |
| `Cost Type Range` | Code | 30 | Maliyet türü aralığı | 5 |
| `Cost Center Code` | Code | 20 | Maliyet merkezi kodu | 6 |
| `Cost Object Code` | Code | 20 | Maliyet nesnesi kodu | 7 |
| `Variant` | Code | 10 | Varyant | 8 |
| `Credit to Cost Type` | Code | 20 | Alacaklandırılacak maliyet türü | 10 |
| `Comment` | Text | 50 | Yorum | 20 |
| `Total Share` | Decimal |  | Toplam pay; FlowField, SQL'de yok, kaynağı Cost Allocation Target | 22 |
| `Blocked` | Boolean |  | Bloke | 30 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 60 |
| `User ID` | Code | 50 | Kullanıcı | 61 |
| `Allocation Source Type` | Option |  | Dağıtım kaynağının geçerliliği (0 İkisi, 1 Gerçekleşen, 2 Bütçe) | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cost Type Range` | [`Cost Type`](#cost-type) | No. ile eşleşir |
| `Cost Center Code` | [`Cost Center`](#cost-center) | Code ile eşleşir |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Code ile eşleşir |
| `Credit to Cost Type` | [`Cost Type`](#cost-type) | No. ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Cost Allocation Target

Maliyet dağıtımının hedefleri

> Tablo numarası 1107. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Allocation Target$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Allocation Target]`.

**Birincil anahtar:** `ID`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Code | 10 | Kimlik numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Target Cost Type` | Code | 20 | Hedef maliyet türü | 5 |
| `Target Cost Center` | Code | 20 | Hedef maliyet merkezi | 6 |
| `Target Cost Object` | Code | 20 | Hedef maliyet nesnesi | 7 |
| `Static Base` | Decimal |  | Durağan matrah | 8 |
| `Static Weighting` | Decimal |  | Durağan ağırlık | 9 |
| `Share` | Decimal |  | Pay | 10 |
| `Percent` | Decimal |  | Yüzde | 11 |
| `Comment` | Text | 50 | Yorum | 20 |
| `Base` | Enum |  | Dağıtım ölçütü (0 Durağan, 1 Muhasebe kayıtları, 2 Bütçe kayıtları, 3 Maliyet türü kayıtları, 4 Maliyet bütçesi kayıtları, 9 Çalışan sayısı, 11 Satılan stok (miktar), 12 Alınan stok (miktar), 13 Satılan stok (tutar), 14 Alınan stok (tutar)) | 30 |
| `No. Filter` | Text | 250 | Numara süzgeci | 31 |
| `Cost Center Filter` | Text | 250 | Maliyet merkezi süzgeci | 32 |
| `Cost Object Filter` | Text | 250 | Maliyet nesnesi süzgeci | 33 |
| `Date Filter Code` | Enum |  | Tarih süzgeci kodu (0 boş, 1 Hafta, 2 Geçen hafta, 3 Ay, 4 Geçen ay, 5 Geçen yılın aynı ayı, 6 Yıl, 7 Geçen yıl, 8 Dönem, 9 Geçen dönem, 10 Geçen yılın aynı dönemi, 11 Mali yıl, 12 Geçen mali yıl) | 34 |
| `Group Filter` | Text | 250 | Grup süzgeci | 35 |
| `Allocation Target Type` | Enum |  | Dağıtım hedefi türü (0 Bütün maliyetler, 1 Pay başına yüzde, 2 Pay başına tutar) | 38 |
| `Percent per Share` | Decimal |  | Pay başına yüzde | 40 |
| `Amount per Share` | Decimal |  | Pay başına tutar | 41 |
| `Share Updated on` | Date |  | Payın güncellenme tarihi | 50 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 60 |
| `User ID` | Code | 50 | Kullanıcı | 61 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `ID` | [`Cost Allocation Source`](#cost-allocation-source) | ID ile eşleşir |
| `Target Cost Type` | [`Cost Type`](#cost-type) | No. ile eşleşir |
| `Target Cost Center` | [`Cost Center`](#cost-center) | Code ile eşleşir |
| `Target Cost Object` | [`Cost Object`](#cost-object) | Code ile eşleşir |
| `Cost Center Filter` | [`Cost Center`](#cost-center) | Code ile eşleşir |
| `Cost Object Filter` | [`Cost Object`](#cost-object) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Cost Budget Name

Maliyet bütçesi başlıkları

> Tablo numarası 1110. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Budget Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Budget Name]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |

## Cost Budget Entry

Maliyet bütçesi kayıtları

> Tablo numarası 1109. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Budget Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Budget Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Budget Name` | Code | 10 | Bütçe adı | 2 |
| `Cost Type No.` | Code | 20 | Maliyet türü numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Cost Center Code` | Code | 20 | Maliyet merkezi kodu | 5 |
| `Cost Object Code` | Code | 20 | Maliyet nesnesi kodu | 6 |
| `Amount` | Decimal |  | Tutar | 7 |
| `Description` | Text | 100 | Açıklama | 9 |
| `Document No.` | Code | 20 | Belge numarası | 20 |
| `Source Code` | Code | 10 | Kaynak kodu | 30 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 31 |
| `Allocated` | Boolean |  | Dağıtıldı | 32 |
| `Allocated with Journal No.` | Integer |  | Dağıtımın günlük numarası | 33 |
| `Last Modified By User` | Code | 50 | Son değiştiren kullanıcı | 40 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 42 |
| `Allocation Description` | Text | 80 | Dağıtım açıklaması | 50 |
| `Allocation ID` | Code | 10 | Dağıtım kaynağı numarası | 51 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Budget Name` | [`Cost Budget Name`](#cost-budget-name) | Name ile eşleşir |
| `Cost Type No.` | [`Cost Type`](#cost-type) | No. ile eşleşir |
| `Cost Center Code` | [`Cost Center`](#cost-center) | Code ile eşleşir |
| `Cost Object Code` | [`Cost Object`](#cost-object) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Last Modified By User` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Allocation ID` | [`Cost Allocation Source`](#cost-allocation-source) | ID ile eşleşir |

## Cost Accounting Setup

Maliyet muhasebesi kurulumu (tek satır)

> Tablo numarası 1108. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Accounting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Accounting Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Starting Date for G/L Transfer` | Date |  | Muhasebeden aktarma başlangıcı | 2 |
| `Align G/L Account` | Option |  | Ana hesapla eşitle (0 Eşitleme yok, 1 Otomatik, 2 Sor) | 3 |
| `Align Cost Center Dimension` | Option |  | Maliyet merkezi boyutuyla eşitle (0 Eşitleme yok, 1 Otomatik, 2 Sor) | 4 |
| `Align Cost Object Dimension` | Option |  | Maliyet nesnesi boyutuyla eşitle (0 Eşitleme yok, 1 Otomatik, 2 Sor) | 5 |
| `Last Allocation ID` | Code | 10 | Son dağıtım numarası | 20 |
| `Last Allocation Doc. No.` | Code | 20 | Son dağıtım belge numarası | 30 |
| `Auto Transfer from G/L` | Boolean |  | Muhasebeden kendiliğinden aktar | 100 |
| `Check G/L Postings` | Boolean |  | Muhasebe kayıtlarını denetle | 120 |
| `Cost Center Dimension` | Code | 20 | Maliyet merkezi boyutu | 205 |
| `Cost Object Dimension` | Code | 20 | Maliyet nesnesi boyutu | 206 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cost Center Dimension` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |
| `Cost Object Dimension` | [`Dimension`](01-finans.md#dimension) | Code ile eşleşir |

## Cash Flow Account

Nakit akışı hesapları

> Tablo numarası 841. SQL adı: Business Central'da `[ŞİRKET ADI$Cash Flow Account$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cash Flow Account]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Search Name` | Code | 50 | Arama adı | 3 |
| `Account Type` | Enum |  | Hesap türü (0 Hareket, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 4 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Cash Flow Account Comment | 5 |
| `Blocked` | Boolean |  | Bloke | 6 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 7 |
| `No. of Blank Lines` | Integer |  | Raporda önce bırakılacak boş satır sayısı | 8 |
| `Indentation` | Integer |  | Girinti düzeyi | 9 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 10 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 11 |
| `Cash Flow Forecast Filter` | Code | 20 | Nakit akışı tahmini süzgeci; FlowFilter, SQL'de yok | 12 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Cash Flow Forecast Entry | 13 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 29 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 30 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 34 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Alacaklar, 2 Borçlar, 3 Hazır değerler, 4 Elle girilen çıkış, 5 Elle girilen giriş, 6 Satış siparişleri, 7 Satınalma siparişleri, 8 Duran varlık bütçesi, 9 Duran varlık çıkışı, 10 Servis siparişleri, 11 Muhasebe bütçesi, 14 Proje, 15 Vergi, 16 Azure AI) | 35 |
| `G/L Integration` | Option |  | Muhasebeyle bütünleşme (0 boş, 1 Bakiye, 2 Bütçe, 3 İkisi) | 36 |
| `G/L Account Filter` | Code | 250 | Ana hesap süzgeci | 37 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Totaling` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `G/L Account Filter` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Cash Flow Forecast

Nakit akışı tahmini başlıkları

> Tablo numarası 840. SQL adı: Business Central'da `[ŞİRKET ADI$Cash Flow Forecast$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cash Flow Forecast]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Search Name` | Code | 100 | Arama adı | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 4 |
| `Consider Discount` | Boolean |  | Peşin iskontosunu hesaba kat | 5 |
| `Creation Date` | Date |  | Oluşturma tarihi | 6 |
| `Created By` | Code | 50 | Oluşturan kullanıcı | 7 |
| `Manual Payments To` | Date |  | Elle girilen ödemelerin bitişi | 8 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Cash Flow Account Comment | 9 |
| `No. Series` | Code | 20 | Numara serisi | 10 |
| `Manual Payments From` | Date |  | Elle girilen ödemelerin başlangıcı | 11 |
| `G/L Budget From` | Date |  | Bütçe başlangıcı | 12 |
| `G/L Budget To` | Date |  | Bütçe bitişi | 13 |
| `Consider CF Payment Terms` | Boolean |  | Nakit akışı ödeme koşullarını hesaba kat | 14 |
| `Consider Pmt. Disc. Tol. Date` | Boolean |  | Peşin iskontosu tolerans tarihini hesaba kat | 15 |
| `Consider Pmt. Tol. Amount` | Boolean |  | Ödeme toleransını hesaba kat | 16 |
| `Account No. Filter` | Code | 20 | Hesap numarası süzgeci; FlowFilter, SQL'de yok | 17 |
| `Source Type Filter` | Enum |  | Kaynak türü süzgeci (0 boş, 1 Alacaklar, 2 Borçlar, 3 Hazır değerler, 4 Elle girilen çıkış, 5 Elle girilen giriş, 6 Satış siparişleri, 7 Satınalma siparişleri, 8 Duran varlık bütçesi, 9 Duran varlık çıkışı, 10 Servis siparişleri, 11 Muhasebe bütçesi, 14 Proje, 15 Vergi, 16 Azure AI); FlowFilter, SQL'de yok | 18 |
| `Cash Flow Date Filter` | Date |  | Nakit akışı tarihi süzgeci; FlowFilter, SQL'de yok | 19 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Cash Flow Forecast Entry | 20 |
| `Positive Filter` | Boolean |  | Artı tutarlı mı süzgeci; FlowFilter, SQL'de yok | 21 |
| `Overdue CF Dates to Work Date` | Boolean |  | Vadesi geçenleri çalışma tarihine taşı | 22 |
| `Default G/L Budget Name` | Code | 10 | Varsayılan bütçe adı | 23 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Default G/L Budget Name` | [`G/L Budget Name`](01-finans.md#gl-budget-name) | Name ile eşleşir |

## Cash Flow Forecast Entry

Nakit akışı tahmini kayıtları

> Tablo numarası 847. SQL adı: Business Central'da `[ŞİRKET ADI$Cash Flow Forecast Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cash Flow Forecast Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `User ID` | Code | 50 | Kullanıcı | 2 |
| `Cash Flow Forecast No.` | Code | 20 | Nakit akışı tahmini numarası | 10 |
| `Cash Flow Date` | Date |  | Nakit akışı tarihi | 11 |
| `Document No.` | Code | 20 | Belge numarası | 12 |
| `Cash Flow Account No.` | Code | 20 | Nakit akışı hesabı numarası | 13 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Alacaklar, 2 Borçlar, 3 Hazır değerler, 4 Elle girilen çıkış, 5 Elle girilen giriş, 6 Satış siparişleri, 7 Satınalma siparişleri, 8 Duran varlık bütçesi, 9 Duran varlık çıkışı, 10 Servis siparişleri, 11 Muhasebe bütçesi, 14 Proje, 15 Vergi, 16 Azure AI) | 14 |
| `Description` | Text | 250 | Açıklama | 15 |
| `Overdue` | Boolean |  | Vadesi geçti | 16 |
| `Document Date` | Date |  | Belge tarihi | 17 |
| `Payment Discount` | Decimal |  | Peşin iskontosu | 21 |
| `Associated Entry No.` | Integer |  | Bağlı hareket numarası | 22 |
| `Associated Document No.` | Code | 20 | Bağlı belge numarası | 23 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 24 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 25 |
| `Recurring Method` | Option |  | Yineleme yöntemi (0 boş, 1 Sabit, 2 Değişken) | 26 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 29 |
| `Positive` | Boolean |  | Artı tutarlı mı | 30 |
| `Source No.` | Code | 20 | Kaynak numarası | 33 |
| `G/L Budget Name` | Code | 10 | Muhasebe bütçesi adı | 35 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 36 |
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
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Cash Flow Forecast No.` | [`Cash Flow Forecast`](#cash-flow-forecast) | No. ile eşleşir |
| `Cash Flow Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Source Type = Liquid Funds iken |
| `Source No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Document No. ile eşleşir; Source Type = Receivables iken |
| `Source No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Document No. ile eşleşir; Source Type = Payables iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Assets Budget iken |
| `Source No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Source Type = Sales Orders iken |
| `Source No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Source Type = Purchase Orders iken |
| `Source No.` | [`Cash Flow Manual Expense`](#cash-flow-manual-expense) | Code ile eşleşir; Source Type = Cash Flow Manual Expense iken |
| `Source No.` | [`Cash Flow Manual Revenue`](#cash-flow-manual-revenue) | Code ile eşleşir; Source Type = Cash Flow Manual Revenue iken |
| `Source No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Source Type = Job iken |
| `Source No.` | [`Service Header`](15-servis.md#service-header) | No. ile eşleşir; Source Type = Service Orders iken |
| `G/L Budget Name` | [`G/L Budget Name`](01-finans.md#gl-budget-name) | Name ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Cash Flow Worksheet Line

Nakit akışı çalışma sayfası satırları

> Tablo numarası 846. SQL adı: Business Central'da `[ŞİRKET ADI$Cash Flow Worksheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cash Flow Worksheet Line]`.

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Cash Flow Forecast No.` | Code | 20 | Nakit akışı tahmini numarası | 3 |
| `Cash Flow Date` | Date |  | Nakit akışı tarihi | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Cash Flow Account No.` | Code | 20 | Nakit akışı hesabı numarası | 6 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Alacaklar, 2 Borçlar, 3 Hazır değerler, 4 Elle girilen çıkış, 5 Elle girilen giriş, 6 Satış siparişleri, 7 Satınalma siparişleri, 8 Duran varlık bütçesi, 9 Duran varlık çıkışı, 10 Servis siparişleri, 11 Muhasebe bütçesi, 14 Proje, 15 Vergi, 16 Azure AI) | 7 |
| `Description` | Text | 250 | Açıklama | 8 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 9 |
| `Document Date` | Date |  | Belge tarihi | 10 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 11 |
| `Pmt. Disc. Tolerance Date` | Date |  | Peşin iskontosu tolerans tarihi | 12 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 13 |
| `Payment Discount` | Decimal |  | Peşin iskontosu | 14 |
| `Associated Entry No.` | Integer |  | Bağlı hareket numarası | 15 |
| `Overdue` | Boolean |  | Vadesi geçti | 16 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 17 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 18 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 30 |
| `Source No.` | Code | 20 | Kaynak numarası | 34 |
| `G/L Budget Name` | Code | 10 | Muhasebe bütçesi adı | 35 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 36 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cash Flow Forecast No.` | [`Cash Flow Forecast`](#cash-flow-forecast) | No. ile eşleşir |
| `Cash Flow Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Source No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Source Type = Liquid Funds iken |
| `Source No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Document No. ile eşleşir; Source Type = Receivables iken |
| `Source No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Document No. ile eşleşir; Source Type = Payables iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Assets Budget iken |
| `Source No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Source Type = Sales Orders iken |
| `Source No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Source Type = Purchase Orders iken |
| `Source No.` | [`Cash Flow Manual Expense`](#cash-flow-manual-expense) | Code ile eşleşir; Source Type = Cash Flow Manual Expense iken |
| `Source No.` | [`Cash Flow Manual Revenue`](#cash-flow-manual-revenue) | Code ile eşleşir; Source Type = Cash Flow Manual Revenue iken |
| `Source No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Source Type = Job iken |
| `Source No.` | [`Service Header`](15-servis.md#service-header) | No. ile eşleşir; Source Type = Service Orders iken |
| `G/L Budget Name` | [`G/L Budget Name`](01-finans.md#gl-budget-name) | Name ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Cash Flow Manual Revenue

Elle girilen nakit girişleri

> Tablo numarası 849. SQL adı: Business Central'da `[ŞİRKET ADI$Cash Flow Manual Revenue$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cash Flow Manual Revenue]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 2 |
| `Cash Flow Account No.` | Code | 20 | Nakit akışı hesabı numarası | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5 |
| `Ending Date` | Date |  | Bitiş tarihi | 6 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 7 |
| `Amount` | Decimal |  | Tutar | 8 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 9 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cash Flow Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |

## Cash Flow Manual Expense

Elle girilen nakit çıkışları

> Tablo numarası 850. SQL adı: Business Central'da `[ŞİRKET ADI$Cash Flow Manual Expense$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cash Flow Manual Expense]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 2 |
| `Cash Flow Account No.` | Code | 20 | Nakit akışı hesabı numarası | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Starting Date` | Date |  | Başlangıç tarihi | 5 |
| `Ending Date` | Date |  | Bitiş tarihi | 6 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 7 |
| `Amount` | Decimal |  | Tutar | 8 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 9 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cash Flow Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |

## Cash Flow Setup

Nakit akışı kurulumu (tek satır)

> Tablo numarası 843. SQL adı: Business Central'da `[ŞİRKET ADI$Cash Flow Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cash Flow Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Cash Flow Forecast No. Series` | Code | 20 | Nakit akışı tahmini numara serisi | 2 |
| `Receivables CF Account No.` | Code | 20 | Alacaklar nakit akışı hesabı | 3 |
| `Payables CF Account No.` | Code | 20 | Borçlar nakit akışı hesabı | 4 |
| `Sales Order CF Account No.` | Code | 20 | Satış siparişi nakit akışı hesabı | 5 |
| `Purch. Order CF Account No.` | Code | 20 | Satınalma siparişi nakit akışı hesabı | 6 |
| `FA Budget CF Account No.` | Code | 20 | Duran varlık bütçesi nakit akışı hesabı | 8 |
| `FA Disposal CF Account No.` | Code | 20 | Elden çıkarma nakit akışı hesabı | 9 |
| `CF No. on Chart in Role Center` | Code | 20 | Rol merkezinde gösterilen tahmin | 11 |
| `Job CF Account No.` | Code | 20 | Proje nakit akışı hesabı | 12 |
| `Automatic Update Frequency` | Option |  | Kendiliğinden güncelleme sıklığı (0 Hiçbir zaman, 1 Günlük, 2 Haftalık) | 13 |
| `Tax CF Account No.` | Code | 20 | Vergi nakit akışı hesabı | 14 |
| `Taxable Period` | Option |  | Vergi dönemi (0 Aylık, 1 Üç aylık, 2 Muhasebe dönemi, 3 Yıllık) | 19 |
| `Tax Payment Window` | DateFormula |  | Vergi ödeme süresi | 20 |
| `Tax Bal. Account Type` | Option |  | Vergi karşı hesap türü (0 boş, 1 Satıcı, 2 Ana hesap) | 21 |
| `Tax Bal. Account No.` | Code | 20 | Vergi karşı hesap numarası | 22 |
| `API Key` | Text | 250 | API anahtarının saklandığı yer | 23 |
| `API URL` | Text | 250 | Tahmin hizmetinin adresi | 24 |
| `Variance %` | Integer |  | Kabul edilen sapma (%) | 25 |
| `Historical Periods` | Integer |  | Geçmiş dönem sayısı | 26 |
| `Horizon` | Integer |  | Tahmin edilecek dönem sayısı | 27 |
| `Period Type` | Option |  | Dönem türü (0 Gün, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl) | 28 |
| `TimeOut` | Integer |  | Zaman aşımı (saniye) | 29 |
| `Service Pass API Key ID` | Guid |  | API anahtarının saklama kimliği | 30 |
| `Time Series Model` | Option |  | Zaman serisi modeli (0 ARIMA, 1 ETS, 2 STL, 3 ETS+ARIMA, 4 ETS+STL, 5 Hepsi, 6 TBATS) | 33 |
| `Azure AI Enabled` | Boolean |  | Azure AI tahmini açık | 34 |
| `Show AzureAI Notification` | Boolean |  | Azure AI bildirimini göster | 35 |
| `Service CF Account No.` | Code | 20 | Servis nakit akışı hesabı | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cash Flow Forecast No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Receivables CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Payables CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Sales Order CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Purch. Order CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `FA Budget CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `FA Disposal CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Job CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Tax CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |
| `Tax Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Tax Bal. Account Type = G/L Account iken |
| `Tax Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Tax Bal. Account Type = Vendor iken |
| `Service CF Account No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir |

## Cost Budget Register

Maliyet bütçesi kayıt defteri

> Tablo numarası 1111. SQL adı: Business Central'da `[ŞİRKET ADI$Cost Budget Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cost Budget Register]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Source` | Option |  | Kaynak (0 Muhasebe bütçesinden aktarma, 1 Maliyet günlüğü, 2 Dağıtım, 3 Elle) | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `From Budget Entry No.` | Integer |  | İlk muhasebe bütçesi kaydı | 4 |
| `To Budget Entry No.` | Integer |  | Son muhasebe bütçesi kaydı | 5 |
| `From Cost Budget Entry No.` | Integer |  | İlk maliyet bütçesi kaydı | 6 |
| `To Cost Budget Entry No.` | Integer |  | Son maliyet bütçesi kaydı | 7 |
| `No. of Entries` | Integer |  | Kayıt sayısı | 8 |
| `Amount` | Decimal |  | Tutar | 15 |
| `Processed Date` | Date |  | İşlenme tarihi | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Closed` | Boolean |  | Kapandı | 23 |
| `Level` | Integer |  | Düzey | 25 |
| `User ID` | Code | 50 | Kullanıcı | 31 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 32 |
| `Cost Budget Name` | Code | 10 | Maliyet bütçesi adı | 33 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `From Budget Entry No.` | [`G/L Budget Entry`](01-finans.md#gl-budget-entry) | Entry No. ile eşleşir |
| `To Budget Entry No.` | [`G/L Budget Entry`](01-finans.md#gl-budget-entry) | Entry No. ile eşleşir |
| `From Cost Budget Entry No.` | [`Cost Budget Entry`](#cost-budget-entry) | Entry No. ile eşleşir |
| `To Cost Budget Entry No.` | [`Cost Budget Entry`](#cost-budget-entry) | Entry No. ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Journal Batch Name` | [`Cost Journal Template`](#cost-journal-template) | Name ile eşleşir |
| `Cost Budget Name` | [`Cost Budget Name`](#cost-budget-name) | Name ile eşleşir |

## Cash Flow Account Comment

Nakit akışı hesaplarının yorumları

> Tablo numarası 842. SQL adı: Business Central'da `[ŞİRKET ADI$Cash Flow Account Comment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cash Flow Account Comment]`.

**Birincil anahtar:** `Table Name`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Enum |  | Tablo adı (0 Nakit akışı tahmini, 1 Nakit akışı hesabı) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Cash Flow Forecast`](#cash-flow-forecast) | No. ile eşleşir; Table Name = Cash Flow Forecast iken |
| `No.` | [`Cash Flow Account`](#cash-flow-account) | No. ile eşleşir; Table Name = Cash Flow Account iken |

## Cash Flow Report Selection

Nakit akışında kullanılacak raporlar

> Tablo numarası 856. SQL adı: Business Central'da `[ŞİRKET ADI$Cash Flow Report Selection$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cash Flow Report Selection]`.

**Birincil anahtar:** `Sequence`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sequence` | Code | 10 | Sıra | 2 |
| `Report ID` | Integer |  | Rapor numarası | 3 |
| `Report Caption` | Text | 250 | Rapor adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 4 |
