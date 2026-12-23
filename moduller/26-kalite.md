# Kalite Yönetimi Modülü

[← Ana sayfa](../README.md) · 13 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Qlty. Inspection Gen. Rule`](#qlty-inspection-gen-rule) | Muayenenin ne zaman ve hangi şablonla oluşacağı | 20 |
| [`Qlty. I. Result Condit. Conf.`](#qlty-i-result-condit-conf) | Test ve sonuca göre kabul koşulları | 11 |
| [`Qlty. Inspection Result`](#qlty-inspection-result) | Muayene sonuçları (kabul, ret) ve izin verdikleri işlemler | 24 |
| [`Qlty. Inspect. Source Config.`](#qlty-inspect-source-config) | Muayenenin veri alacağı kaynak tablolar | 10 |
| [`Qlty. Inspect. Src. Fld. Conf.`](#qlty-inspect-src-fld-conf) | Kaynak tablodan muayeneye taşınan alanlar | 11 |
| [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Muayene şablonu (kalite planı) başlıkları | 6 |
| [`Qlty. Inspection Template Line`](#qlty-inspection-template-line) | Muayene şablonunun testleri | 10 |
| [`Qlty. Test`](#qlty-test) | Kalite testleri (ölçülecek özellikler) | 13 |
| [`Qlty. Test Lookup Value`](#qlty-test-lookup-value) | Testte seçilebilecek değerler | 7 |
| [`Qlty. Inspection Header`](#qlty-inspection-header) | Kalite muayeneleri | 50 |
| [`Qlty. Inspection Line`](#qlty-inspection-line) | Muayenede ölçülen değerler | 18 |
| [`Qlty. Management Setup`](#qlty-management-setup) | Kalite kurulumu (tek satır) | 26 |
| [`Qlty. Workflow Config. Value`](#qlty-workflow-config-value) | Kalite iş akışı adımlarının ayarları | 4 |

## Qlty. Inspection Gen. Rule

Muayenenin ne zaman ve hangi şablonla oluşacağı

> Tablo numarası 20404. SQL adı: `[ŞİRKET ADI$Qlty_ Inspection Gen_ Rule$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Sort Order` | Integer |  | Kuralların denenme sırası | 2 |
| `Intent` | Enum |  | Kuralın amacı (0 Bilinmiyor, 1 Alış, 2 Satış iadesi, 3 Depo girişi, 4 Depo taşıması, 5 Transfer, 6 Üretim, 7 Montaj) | 3 |
| `Schedule Group` | Code | 20 | Zamanlama grubu | 4 |
| `Template Code` | Code | 20 | Şablon kodu | 10 |
| `Source Table No.` | Integer |  | Kaynak tablo numarası | 12 |
| `Condition Filter` | Text | 2048 | Koşul süzgeci | 13 |
| `Description` | Text | 100 | Açıklama | 14 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 15 |
| `Table ID Filter` | Integer |  | Tablo numarası süzgeci; FlowFilter, SQL'de yok | 18 |
| `Item Filter` | Text | 2048 | Stok süzgeci | 19 |
| `Item Attribute Filter` | Text | 2048 | Stok özelliği süzgeci | 20 |
| `Activation Trigger` | Enum |  | Kuralın hangi durumda çalışacağı (0 Elle veya kendiliğinden, 1 Yalnızca elle, 2 Yalnızca kendiliğinden, 3 Kapalı) | 21 |
| `Warehouse Receipt Trigger` | Enum |  | Depo mal girişinde tetikleme (0 Hiçbir zaman, 1 Depo girişi oluşturulunca, 2 Depo girişi kaydedilince) | 22 |
| `Purchase Order Trigger` | Enum |  | Satınalma mal girişinde tetikleme (0 Hiçbir zaman, 1 Satınalma siparişi teslim alınınca, 2 Satınalma siparişi serbest bırakılınca) | 23 |
| `Sales Return Trigger` | Enum |  | Satış iadesinde tetikleme (0 Hiçbir zaman, 1 Satış iadesi teslim alınınca) | 24 |
| `Transfer Order Trigger` | Enum |  | Transfer girişinde tetikleme (0 Hiçbir zaman, 1 Transfer teslim alınınca) | 25 |
| `Production Order Trigger` | Enum |  | Üretimde tetikleme (0 Hiçbir zaman, 1 Üretim çıktısı kaydedilince, 2 Üretim emri serbest bırakılınca, 3 Serbest üretim emri yenilenince) | 26 |
| `Assembly Trigger` | Enum |  | Montajda tetikleme (0 Hiçbir zaman, 1 Montaj çıktısı kaydedilince) | 27 |
| `Warehouse Movement Trigger` | Enum |  | Depo taşımasında tetikleme (0 Hiçbir zaman, 1 Depo taşıması kaydedilince) | 28 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Template Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Code ile eşleşir |

## Qlty. I. Result Condit. Conf.

Test ve sonuca göre kabul koşulları

> Tablo numarası 20412. SQL adı: `[ŞİRKET ADI$Qlty_ I_ Result Condit_ Conf_$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Condition Type`, `Target Code`, `Target Re-inspection No.`, `Target Line No.`, `Test Code`, `Result Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Condition Type` | Enum |  | Koşulun düzeyi (0 Test, 1 Şablon, 2 Muayene) | 1 |
| `Target Code` | Code | 20 | Test, şablon veya muayene numarası | 2 |
| `Target Re-inspection No.` | Integer |  | Yeniden muayene sırası | 3 |
| `Target Line No.` | Integer |  | Satır numarası | 4 |
| `Test Code` | Code | 20 | Test kodu | 5 |
| `Result Code` | Code | 20 | Sonuç kodu | 6 |
| `Result Description` | Text | 100 | Sonuç açıklaması; FlowField, SQL'de yok, kaynağı Qlty. Inspection Result | 7 |
| `Condition` | Text | 500 | Koşul | 8 |
| `Condition Description` | Text | 500 | Koşulun açıklaması | 9 |
| `Priority` | Integer |  | Öncelik | 10 |
| `Result Visibility` | Enum |  | Sonucun görünürlüğü (0 Yalnızca kurulumda, 1 Öne çıkarılan) | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Target Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Code ile eşleşir; Condition Type = Template iken |
| `Target Code` | [`Qlty. Inspection Header`](#qlty-inspection-header) | No. ile eşleşir; Condition Type = Inspection iken |
| `Target Code` | [`Qlty. Test`](#qlty-test) | Code ile eşleşir; Condition Type = Test iken |
| `Target Line No.` | [`Qlty. Inspection Template Line`](#qlty-inspection-template-line) | Line No. ile eşleşir; Template Code = Target Code; Condition Type = Template iken |
| `Target Line No.` | [`Qlty. Inspection Line`](#qlty-inspection-line) | Line No. ile eşleşir; Inspection No. = Target Code; Re-inspection No. = Target Re-inspection No.; Condition Type = Inspection iken |
| `Test Code` | [`Qlty. Test`](#qlty-test) | Code ile eşleşir |
| `Result Code` | [`Qlty. Inspection Result`](#qlty-inspection-result) | Code ile eşleşir |

## Qlty. Inspection Result

Muayene sonuçları (kabul, ret) ve izin verdikleri işlemler

> Tablo numarası 20411. SQL adı: `[ŞİRKET ADI$Qlty_ Inspection Result$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Evaluation Sequence` | Integer |  | Değerlendirme sırası | 3 |
| `Copy Behavior` | Enum |  | Yeni testlere kopyalanma biçimi (0 Sonucu kendiliğinden kopyala, 1 Kopyalama) | 4 |
| `Result Visibility` | Enum |  | Sonucun görünürlüğü (0 Yalnızca kurulumda, 1 Öne çıkarılan) | 5 |
| `Default Number Condition` | Text | 500 | Sayısal testler için varsayılan koşul | 10 |
| `Default Text Condition` | Text | 500 | Metin testleri için varsayılan koşul | 11 |
| `Default Boolean Condition` | Text | 500 | Evet/hayır testleri için varsayılan koşul | 12 |
| `Result Category` | Enum |  | Sonucun kategorisi (0 Sınıflanmamış, 1 Kabul, 2 Ret) | 13 |
| `Finish Allowed` | Enum |  | Muayeneyi bitirmeye izin (0 Bitirilebilir, 1 Bitirilemez) | 14 |
| `Item Tracking Allow Sales` | Enum |  | Bu sonuçta satışa izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 20 |
| `Item Tracking Allow Asm. Cons.` | Enum |  | Bu sonuçta montaj sarfına izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 21 |
| `Item Tracking Allow Consump.` | Enum |  | Bu sonuçta üretim sarfına izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 22 |
| `Item Tracking Allow Output` | Enum |  | Bu sonuçta üretim çıktısına izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 23 |
| `Item Tracking Allow Purchase` | Enum |  | Bu sonuçta satınalmaya izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 24 |
| `Item Tracking Allow Transfer` | Enum |  | Bu sonuçta transfere izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 25 |
| `Item Tracking Allow Asm. Out.` | Enum |  | Bu sonuçta montaj çıktısına izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 26 |
| `Item Tracking Allow Invt. Mov.` | Enum |  | Bu sonuçta stok taşımaya izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 27 |
| `Item Tracking Allow Invt. Pick` | Enum |  | Bu sonuçta stok toplamaya izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 28 |
| `Item Tracking Allow Invt. PA` | Enum |  | Bu sonuçta stok yerleştirmeye izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 29 |
| `Item Tracking Allow Movement` | Enum |  | Bu sonuçta depo taşımaya izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 30 |
| `Item Tracking Allow Pick` | Enum |  | Bu sonuçta depo toplamaya izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 31 |
| `Item Tracking Allow Put-Away` | Enum |  | Bu sonuçta depo yerleştirmeye izin (0 İzin ver, 1 Engelle, 2 Yalnızca bitmişse izin ver) | 32 |
| `Override Style` | Text | 100 | Ekrandaki renk | 50 |

## Qlty. Inspect. Source Config.

Muayenenin veri alacağı kaynak tablolar

> Tablo numarası 20407. SQL adı: `[ŞİRKET ADI$Qlty_ Inspect_ Source Config_$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `From Table No.` | Integer |  | Kaynak tablo numarası | 2 |
| `From Table Caption` | Text | 249 | Kaynak tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 3 |
| `From Table Filter` | Text | 250 | Kaynak tablo süzgeci | 4 |
| `To Table No.` | Integer |  | Hedef tablo numarası | 5 |
| `To Table Caption` | Text | 249 | Hedef tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 6 |
| `To Type` | Enum |  | Hedef türü | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Sort Order` | Integer |  | Kuralların denenme sırası | 9 |
| `Enabled` | Boolean |  | Etkin | 11 |

## Qlty. Inspect. Src. Fld. Conf.

Kaynak tablodan muayeneye taşınan alanlar

> Tablo numarası 20409. SQL adı: `[ŞİRKET ADI$Qlty_ Inspect_ Src_ Fld_ Conf_$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `From Table No.` | Integer |  | Kaynak tablo numarası | 2 |
| `To Table No.` | Integer |  | Hedef tablo numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `From Field No.` | Integer |  | Kaynak alan numarası | 5 |
| `From Field Name` | Text | 250 | Kaynak alan adı; FlowField, SQL'de yok, kaynağı Field | 6 |
| `To Field No.` | Integer |  | Hedef alan numarası | 7 |
| `To Field Name` | Text | 250 | Hedef alan adı; FlowField, SQL'de yok, kaynağı Field | 8 |
| `To Type` | Enum |  | Hedef türü | 9 |
| `Display As` | Text | 80 | Ekrandaki başlık | 10 |
| `Priority Test` | Enum |  | Öncelik sınaması (0 Normal, 1 Öncelikli) | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Qlty. Inspect. Source Config.`](#qlty-inspect-source-config) | Code ile eşleşir |

## Qlty. Inspection Template Hdr.

Muayene şablonu (kalite planı) başlıkları

> Tablo numarası 20402. SQL adı: `[ŞİRKET ADI$Qlty_ Inspection Template Hdr_$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Copied From Template Code` | Code | 20 | Kopyalandığı şablon kodu | 7 |
| `Sample Source` | Enum |  | Örneklemin belirlenme biçimi (0 boş, 1 Sabit miktar, 2 Miktarın yüzdesi) | 17 |
| `Sample Fixed Amount` | Integer |  | Sabit örnek sayısı | 18 |
| `Sample Percentage` | Decimal |  | Örnek oranı (%) | 19 |

## Qlty. Inspection Template Line

Muayene şablonunun testleri

> Tablo numarası 20403. SQL adı: `[ŞİRKET ADI$Qlty_ Inspection Template Line$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Template Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Template Code` | Code | 20 | Şablon kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Test Code` | Code | 20 | Test kodu | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Test Value Type` | Enum |  | Test değerinin türü (0 Ondalık sayı, 1 Tam sayı, 2 Evet/hayır, 3 Metin, 4 Seçenek, 5 Tablodan seçim, 6 Tarih ve saat, 7 Tarih, 8 Etiket, 10 Metin ifadesi); FlowField, SQL'de yok, kaynağı Qlty. Test | 5 |
| `Allowable Values` | Text | 500 | İzin verilen değerler; FlowField, SQL'de yok, kaynağı Qlty. Test | 7 |
| `Copied From Template Code` | Code | 20 | Kopyalandığı şablon kodu | 10 |
| `Default Value` | Text | 250 | Varsayılan değer; FlowField, SQL'de yok, kaynağı Qlty. Test | 11 |
| `Expression Formula` | Text | 500 | Hesaplama formülü | 12 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Template Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Code ile eşleşir |
| `Test Code` | [`Qlty. Test`](#qlty-test) | Code ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Qlty. Test

Kalite testleri (ölçülecek özellikler)

> Tablo numarası 20401. SQL adı: `[ŞİRKET ADI$Qlty_ Test$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Test Value Type` | Enum |  | Test değerinin türü (0 Ondalık sayı, 1 Tam sayı, 2 Evet/hayır, 3 Metin, 4 Seçenek, 5 Tablodan seçim, 6 Tarih ve saat, 7 Tarih, 8 Etiket, 10 Metin ifadesi) | 3 |
| `Allowable Values` | Text | 500 | İzin verilen değerler | 5 |
| `Lookup Table No.` | Integer |  | Seçim listesinin tablo numarası | 6 |
| `Lookup Table Caption` | Text | 250 | Seçim listesinin tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 7 |
| `Lookup Field No.` | Integer |  | Seçim listesinin alan numarası | 8 |
| `Lookup Field Caption` | Text | 250 | Seçim listesinin alan adı; FlowField, SQL'de yok, kaynağı Field | 9 |
| `Lookup Table Filter` | Text | 400 | Değerlerin seçildiği tablo süzgeci | 10 |
| `Default Value` | Text | 250 | Varsayılan değer | 16 |
| `Case Sensitive` | Enum |  | Büyük/küçük harf duyarlılığı (0 Duyarlı, 1 Duyarsız) | 17 |
| `Expression Formula` | Text | 500 | Hesaplama formülü | 18 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 22 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Qlty. Test Lookup Value

Testte seçilebilecek değerler

> Tablo numarası 20408. SQL adı: `[ŞİRKET ADI$Qlty_ Test Lookup Value$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Lookup Group Code`, `Value`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Lookup Group Code` | Code | 20 | Seçim grubu kodu | 1 |
| `Value` | Code | 100 | Değer | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Custom 1` | Text | 250 | Ek bilgi 1 | 4 |
| `Custom 2` | Text | 250 | Ek bilgi 2 | 5 |
| `Custom 3` | Text | 250 | Ek bilgi 3 | 6 |
| `Custom 4` | Text | 250 | Ek bilgi 4 | 7 |

## Qlty. Inspection Header

Kalite muayeneleri

> Tablo numarası 20405. SQL adı: `[ŞİRKET ADI$Qlty_ Inspection Header$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `No.`, `Re-inspection No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Re-inspection No.` | Integer |  | Yeniden muayene sırası (0: ilk muayene) | 2 |
| `Most Recent Re-inspection` | Boolean |  | En son yeniden muayene | 4 |
| `Template Code` | Code | 20 | Şablon kodu | 5 |
| `Description` | Text | 250 | Açıklama | 6 |
| `Status` | Enum |  | Durum (0 Açık, 1 Bitti) | 8 |
| `Source Quantity (Base)` | Decimal |  | Kaynak belgedeki miktar (temel birimde) | 11 |
| `Pass Quantity` | Decimal |  | Uygun miktar | 13 |
| `Fail Quantity` | Decimal |  | Uygun olmayan miktar | 15 |
| `Sample Size` | Integer |  | Örnek sayısı | 17 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 21 |
| `Planned Start Date` | DateTime |  | Planlanan başlangıç tarihi | 23 |
| `Finished Date` | DateTime |  | Bitiş (kapanış) tarihi | 25 |
| `Finished By User ID` | Code | 50 | Bitiren kullanıcı | 26 |
| `Result Code` | Code | 20 | Sonuç kodu | 31 |
| `Result Description` | Text | 100 | Sonuç açıklaması; FlowField, SQL'de yok, kaynağı Qlty. Inspection Result | 32 |
| `Evaluation Sequence` | Integer |  | Değerlendirme sırası | 33 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 35 |
| `Most Recent Picture` | Media |  | En son resim | 41 |
| `Existing Inspections This Rec.` | Integer |  | Bu kayıt için muayene sayısı; FlowField, SQL'de yok, kaynağı Qlty. Inspection Header | 45 |
| `Existing Inspections This Item` | Integer |  | Bu stok için muayene sayısı; FlowField, SQL'de yok, kaynağı Qlty. Inspection Header | 46 |
| `Source Table No.` | Integer |  | Kaynak tablo numarası | 51 |
| `Source Table Name` | Text | 249 | Kaynak tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 52 |
| `Source Type` | Integer |  | Kaynak türü | 53 |
| `Source Sub Type` | Integer |  | Kaynak alt türü | 54 |
| `Source Document No.` | Code | 20 | Kaynak belge numarası | 55 |
| `Source Document Line No.` | Integer |  | Kaynak belge satır numarası | 56 |
| `Source Task No.` | Code | 20 | Kaynak operasyon numarası | 58 |
| `Source Item No.` | Code | 20 | Kaynak stok numarası | 61 |
| `Source Variant Code` | Code | 10 | Kaynak varyant kodu | 62 |
| `Source Serial No.` | Code | 50 | Kaynak seri numarası | 65 |
| `Source Lot No.` | Code | 50 | Kaynak lot numarası | 66 |
| `Source Package No.` | Code | 50 | Kaynak paket numarası | 67 |
| `Trigger Record Table No.` | Integer |  | Muayeneyi başlatan tablo numarası | 71 |
| `Trigger RecordId` | RecordId |  | Muayeneyi başlatan kaydın RecordID değeri | 72 |
| `Source Record Table No.` | Integer |  | Kaynak kaydın tablo numarası | 75 |
| `Source RecordId` | RecordId |  | Kaynak kaydın RecordID değeri | 76 |
| `Source RecordId 2` | RecordId |  | 2. kaynak kaydın RecordID değeri | 78 |
| `Source RecordId 3` | RecordId |  | 3. kaynak kaydın RecordID değeri | 79 |
| `Source RecordId 4` | RecordId |  | 4. kaynak kaydın RecordID değeri | 80 |
| `Source Custom 1` | Text | 60 | Kaynaktan gelen özel alan 1 | 90 |
| `Source Custom 2` | Text | 60 | Kaynaktan gelen özel alan 2 | 91 |
| `Source Custom 3` | Text | 60 | Kaynaktan gelen özel alan 3 | 92 |
| `Source Custom 4` | Text | 60 | Kaynaktan gelen özel alan 4 | 93 |
| `Source Custom 5` | Text | 60 | Kaynaktan gelen özel alan 5 | 94 |
| `Source Custom 6` | Text | 60 | Kaynaktan gelen özel alan 6 | 95 |
| `Source Custom 7` | Integer |  | Kaynaktan gelen özel alan 7 | 96 |
| `Source Custom 8` | Integer |  | Kaynaktan gelen özel alan 8 | 97 |
| `Source Custom 9` | Decimal |  | Kaynaktan gelen özel alan 9 | 98 |
| `Source Custom 10` | Decimal |  | Kaynaktan gelen özel alan 10 | 99 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Template Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Code ile eşleşir |
| `Assigned User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Result Code` | [`Qlty. Inspection Result`](#qlty-inspection-result) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Source Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Source Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Source Item No. |

## Qlty. Inspection Line

Muayenede ölçülen değerler

> Tablo numarası 20406. SQL adı: `[ŞİRKET ADI$Qlty_ Inspection Line$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Inspection No.`, `Re-inspection No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Inspection No.` | Code | 20 | Muayene numarası | 1 |
| `Re-inspection No.` | Integer |  | Yeniden muayene sırası (0: ilk muayene) | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Template Code` | Code | 20 | Şablon kodu | 4 |
| `Template Line No.` | Integer |  | Şablon satır numarası | 5 |
| `Test Code` | Code | 20 | Test kodu | 12 |
| `Description` | Text | 100 | Açıklama | 13 |
| `Test Value Type` | Enum |  | Test değerinin türü (0 Ondalık sayı, 1 Tam sayı, 2 Evet/hayır, 3 Metin, 4 Seçenek, 5 Tablodan seçim, 6 Tarih ve saat, 7 Tarih, 8 Etiket, 10 Metin ifadesi); FlowField, SQL'de yok, kaynağı Qlty. Test | 14 |
| `Allowable Values` | Text | 500 | İzin verilen değerler | 16 |
| `Test Value` | Text | 250 | Ölçülen değer | 18 |
| `Test Value Blob` | Blob |  | Ölçülen uzun değer | 19 |
| `Derived Numeric Value` | Decimal |  | Sayısal karşılığı | 25 |
| `Result Code` | Code | 20 | Sonuç kodu | 28 |
| `Result Description` | Text | 100 | Sonuç açıklaması; FlowField, SQL'de yok, kaynağı Qlty. Inspection Result | 29 |
| `Evaluation Sequence` | Integer |  | Değerlendirme sırası | 30 |
| `Failure State` | Enum |  | Uygun olmama durumu (0 boş, 1 Kabul edilebilir kalite düzeyinden kaldı, 2 Kabul ölçütünden kaldı) | 33 |
| `Non-Conformance Inspection No.` | Code | 20 | Uygunsuzluk muayenesi numarası | 34 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 35 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Template Code` | [`Qlty. Inspection Header`](#qlty-inspection-header) | Template Code ile eşleşir |
| `Template Line No.` | [`Qlty. Inspection Template Line`](#qlty-inspection-template-line) | Line No. ile eşleşir; Template Code = Template Code |
| `Test Code` | [`Qlty. Test`](#qlty-test) | Code ile eşleşir |
| `Result Code` | [`Qlty. Inspection Result`](#qlty-inspection-result) | Code ile eşleşir |
| `Unit of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Qlty. Management Setup

Kalite kurulumu (tek satır)

> Tablo numarası 20400. SQL adı: `[ŞİRKET ADI$Qlty_ Management Setup$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Quality Inspection Nos.` | Code | 20 | Kalite muayenesi numara serisi | 2 |
| `Inspection Creation Option` | Enum |  | Muayene zaten varsa ne yapılsın (0 Her zaman yeni muayene, 1 Eşleşen muayene bitmişse yeniden muayene, 2 Her zaman yeniden muayene, 3 Varsa açık muayene, 4 Varsa herhangi bir muayene) | 4 |
| `Inspection Search Criteria` | Enum |  | Var olan muayeneyi arama ölçütü (0 Standart kaynak alanlarıyla, 1 Kaynak kayıtla, 2 Seri/lot ile, 3 Yalnızca belge ve stokla) | 5 |
| `Certificate Contact No.` | Code | 20 | Sertifikada gösterilecek ilgili kişi | 6 |
| `Production Order Trigger` | Enum |  | Üretimde tetikleme (0 Hiçbir zaman, 1 Üretim çıktısı kaydedilince, 2 Üretim emri serbest bırakılınca, 3 Serbest üretim emri yenilenince) | 10 |
| `Production Update Control` | Enum |  | Üretim değişince muayenenin güncellenmesi (0 Kaynak değişince güncelle, 1 Güncelleme) | 11 |
| `Item Tracking Before Finishing` | Enum |  | Bitirmeden önce stok izleme zorunluluğu (0 Seri/lot olmadan izin ver, 1 Yalnızca kaydedilmiş seri/lot, 2 Rezerve veya kaydedilmiş seri/lot, 3 Boş olmayan her değer) | 24 |
| `Scheduler Template Code` | Code | 20 | Zamanlanmış iş şablonu | 26 |
| `Additional Picture Handling` | Enum |  | Resmin ayrıca nereye ekleneceği (0 Yok, 1 Ek olarak sakla, 2 Ek olarak sakla ve OneDrive'a yükle) | 27 |
| `Inspection Selection Criteria` | Enum |  | Sonucu belirleyen muayene ölçütü (0 Eşleşen herhangi biri, 1 En son değiştirilen, 2 En yeni, 3 Eşleşen bitmiş herhangi biri, 4 En son değiştirilen bitmiş, 5 En yeni bitmiş) | 28 |
| `Warehouse Trigger` | Enum |  | Depo kaydında tetikleme (0 Hiçbir zaman, 1 Depo taşıması kaydedilince) | 29 |
| `Item Reclass. Batch Name` | Code | 10 | Stok yeniden sınıflama günlüğü grubu | 73 |
| `Whse. Reclass. Batch Name` | Code | 10 | Depo yeniden sınıflama günlüğü grubu | 74 |
| `Max Rows Field Lookups` | Integer |  | Aramada en çok satır sayısı | 91 |
| `Prod. Trigger Output Condition` | Enum |  | Çıktıda tetikleme koşulu (0 Her çıktı kaydı (süre veya miktar), 1 Miktarlı her çıktı, 2 Yalnızca sağlam miktar varsa, 3 Yalnızca fire varsa) | 92 |
| `Movement Worksheet Name` | Code | 10 | Taşıma çalışma sayfası adı | 93 |
| `Item Journal Batch Name` | Code | 10 | Stok günlüğü grubu adı | 95 |
| `Whse. Item Journal Batch Name` | Code | 10 | Depo günlüğü grubu adı | 96 |
| `Warehouse Receipt Trigger` | Enum |  | Depo mal girişinde tetikleme (0 Hiçbir zaman, 1 Depo girişi oluşturulunca, 2 Depo girişi kaydedilince) | 97 |
| `Purchase Order Trigger` | Enum |  | Satınalma mal girişinde tetikleme (0 Hiçbir zaman, 1 Satınalma siparişi teslim alınınca, 2 Satınalma siparişi serbest bırakılınca) | 98 |
| `Sales Return Trigger` | Enum |  | Satış iadesinde tetikleme (0 Hiçbir zaman, 1 Satış iadesi teslim alınınca) | 99 |
| `Transfer Order Trigger` | Enum |  | Transfer girişinde tetikleme (0 Hiçbir zaman, 1 Transfer teslim alınınca) | 100 |
| `Assembly Trigger` | Enum |  | Montajda tetikleme (0 Hiçbir zaman, 1 Montaj çıktısı kaydedilince) | 101 |
| `Checklist Items Registered` | Boolean |  | Kurulum adımları kaydedildi | 102 |
| `Guided Experience Registered` | Boolean |  | Yönlendirmeli kurulum kaydedildi | 103 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Quality Inspection Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Certificate Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Scheduler Template Code` | [`Qlty. Inspection Template Hdr.`](#qlty-inspection-template-hdr) | Code ile eşleşir |

## Qlty. Workflow Config. Value

Kalite iş akışı adımlarının ayarları

> Tablo numarası 20435. SQL adı: `[ŞİRKET ADI$Qlty_ Workflow Config_ Value$bc7b3891-f61b-4883-bbb3-384cdef88bec]` (Quality Management uygulaması).

**Birincil anahtar:** `Template Key`, `Table ID`, `Record ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Template Key` | Text | 20 | Şablon anahtarı | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 3 |
| `Value` | Text | 100 | Değer | 10 |
