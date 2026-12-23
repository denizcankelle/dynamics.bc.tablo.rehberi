# Depo Yönetimi Modülü

[← Ana sayfa](../README.md) · 62 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Warehouse Entry`](#warehouse-entry) | Depo hareketleri (raf bazında miktar) | 44 |
| [`Bin`](#bin) | Raflar (depo adresleri) | 18 |
| [`Bin Content`](#bin-content) | Raf içeriği: stokun rafla ilişkisi, en az ve en çok miktarı | 33 |
| [`Bin Type`](#bin-type) | Raf türleri | 6 |
| [`Bin Template`](#bin-template) | Raf oluşturma şablonları | 13 |
| [`Zone`](#zone) | Depo bölgeleri | 8 |
| [`Warehouse Class`](#warehouse-class) | Depo sınıfları (soğuk, tehlikeli vb.) | 2 |
| [`Special Equipment`](#special-equipment) | Özel ekipmanlar (forklift vb.) | 2 |
| [`Warehouse Employee`](#warehouse-employee) | Kullanıcıların yetkili olduğu lokasyonlar | 4 |
| [`Warehouse Setup`](#warehouse-setup) | Depo kurulumu (tek satır) | 21 |
| [`Warehouse Receipt Header`](#warehouse-receipt-header) | Açık depo mal girişi başlıkları | 19 |
| [`Warehouse Receipt Line`](#warehouse-receipt-line) | Açık depo mal girişi satırları | 43 |
| [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | Kaydedilmiş depo mal girişi başlıkları | 13 |
| [`Posted Whse. Receipt Line`](#posted-whse-receipt-line) | Kaydedilmiş depo mal girişi satırları | 45 |
| [`Warehouse Shipment Header`](#warehouse-shipment-header) | Açık depo sevkiyatı başlıkları | 23 |
| [`Warehouse Shipment Line`](#warehouse-shipment-line) | Açık depo sevkiyatı satırları | 45 |
| [`Posted Whse. Shipment Header`](#posted-whse-shipment-header) | Kaydedilmiş depo sevkiyatı başlıkları | 16 |
| [`Posted Whse. Shipment Line`](#posted-whse-shipment-line) | Kaydedilmiş depo sevkiyatı satırları | 32 |
| [`Warehouse Activity Header`](#warehouse-activity-header) | Açık yerleştirme, toplama ve taşıma başlıkları | 33 |
| [`Warehouse Activity Line`](#warehouse-activity-line) | Açık yerleştirme, toplama ve taşıma satırları | 66 |
| [`Registered Whse. Activity Hdr.`](#registered-whse-activity-hdr) | Kaydedilmiş yerleştirme, toplama ve taşıma başlıkları | 12 |
| [`Registered Whse. Activity Line`](#registered-whse-activity-line) | Kaydedilmiş yerleştirme, toplama ve taşıma satırları | 43 |
| [`Warehouse Request`](#warehouse-request) | Serbest bırakılan belgelerin depo istekleri | 18 |
| [`Whse. Pick Request`](#whse-pick-request) | Toplama istekleri | 11 |
| [`Whse. Put-away Request`](#whse-put-away-request) | Yerleştirme istekleri | 7 |
| [`Warehouse Journal Template`](#warehouse-journal-template) | Depo günlüğü şablonları | 15 |
| [`Warehouse Journal Batch`](#warehouse-journal-batch) | Depo günlüğü grupları | 10 |
| [`Warehouse Journal Line`](#warehouse-journal-line) | Kaydedilmemiş depo günlüğü satırları | 57 |
| [`Warehouse Register`](#warehouse-register) | Depo kayıt defteri | 8 |
| [`Whse. Item Tracking Line`](#whse-item-tracking-line) | Depo belgelerindeki seri, lot ve paket satırları | 34 |
| [`Whse. Item Entry Relation`](#whse-item-entry-relation) | Depo belgesi ile stok hareketinin bağı | 12 |
| [`Whse. Worksheet Template`](#whse-worksheet-template) | Depo çalışma sayfası şablonları | 5 |
| [`Whse. Worksheet Name`](#whse-worksheet-name) | Depo çalışma sayfası adları | 5 |
| [`Whse. Worksheet Line`](#whse-worksheet-line) | Depo çalışma sayfası satırları | 45 |
| [`Whse. Internal Pick Header`](#whse-internal-pick-header) | Depo içi toplama başlıkları | 13 |
| [`Whse. Internal Pick Line`](#whse-internal-pick-line) | Depo içi toplama satırları | 25 |
| [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | Depo içi yerleştirme başlıkları | 13 |
| [`Whse. Internal Put-away Line`](#whse-internal-put-away-line) | Depo içi yerleştirme satırları | 25 |
| [`Internal Movement Header`](#internal-movement-header) | Depo içi taşıma başlıkları | 10 |
| [`Internal Movement Line`](#internal-movement-line) | Depo içi taşıma satırları | 18 |
| [`Posted Invt. Pick Header`](#posted-invt-pick-header) | Kaydedilmiş stok toplama başlıkları | 21 |
| [`Posted Invt. Pick Line`](#posted-invt-pick-line) | Kaydedilmiş stok toplama satırları | 38 |
| [`Posted Invt. Put-away Header`](#posted-invt-put-away-header) | Kaydedilmiş stok yerleştirme başlıkları | 21 |
| [`Posted Invt. Put-away Line`](#posted-invt-put-away-line) | Kaydedilmiş stok yerleştirme satırları | 38 |
| [`Registered Invt. Movement Hdr.`](#registered-invt-movement-hdr) | Kaydedilmiş stok taşıma başlıkları | 20 |
| [`Registered Invt. Movement Line`](#registered-invt-movement-line) | Kaydedilmiş stok taşıma satırları | 36 |
| [`Put-away Template Header`](#put-away-template-header) | Yerleştirme şablonları | 2 |
| [`Put-away Template Line`](#put-away-template-line) | Yerleştirme şablonunun raf arama kuralları | 9 |
| [`Item Identifier`](#item-identifier) | El terminalinde okutulan stok tanımlayıcıları | 4 |
| [`Whse. Cross-Dock Opportunity`](#whse-cross-dock-opportunity) | Çapraz sevkiyat olanakları: gelen malın doğrudan sevk edileceği belgeler | 36 |
| [`Warehouse Comment Line`](#warehouse-comment-line) | Depo belgelerinin yorumları | 7 |
| [`Warehouse Source Filter`](#warehouse-source-filter) | Depo belgesine kaynak seçen kayıtlı süzgeçler | 48 |
| [`Warehouse Reason Code`](#warehouse-reason-code) | Depo neden kodları | 2 |
| [`Bin Creation Wksh. Template`](#bin-creation-wksh-template) | Raf oluşturma sayfası şablonları | 5 |
| [`Bin Creation Wksh. Name`](#bin-creation-wksh-name) | Raf oluşturma sayfası adları | 6 |
| [`Bin Creation Worksheet Line`](#bin-creation-worksheet-line) | Toplu raf oluşturma satırları | 26 |
| [`ADCS User`](#adcs-user) | El terminali kullanıcıları | 2 |
| [`Miniform Header`](#miniform-header) | El terminali ekranları | 8 |
| [`Miniform Line`](#miniform-line) | El terminali ekranının satırları | 9 |
| [`Miniform Function`](#miniform-function) | El terminali ekranının işlevleri | 2 |
| [`Miniform Function Group`](#miniform-function-group) | El terminali işlev tuşları | 3 |
| [`Report Selection Warehouse`](#report-selection-warehouse) | Depo belgelerinde kullanılacak raporlar | 4 |

## Warehouse Entry

Depo hareketleri (raf bazında miktar)

> Tablo numarası 7312. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Entry]`.

> Raf bazında stok, `Qty. (Base)` toplanarak bulunur.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Registering Date` | Date |  | Depo kayıt tarihi | 4 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 5 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 6 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Item No.` | Code | 20 | Stok numarası | 9 |
| `Quantity` | Decimal |  | Miktar | 10 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 11 |
| `Warehouse Register No.` | Integer |  | Depo defteri numarası | 12 |
| `SIFT Bucket No.` | Integer |  | Toplam (SIFT) kovası numarası | 13 |
| `Source Type` | Integer |  | Kaynak türü | 20 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 21 |
| `Source No.` | Code | 20 | Kaynak numarası | 22 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 23 |
| `Source Subline No.` | Integer |  | Kaynak alt satır numarası | 24 |
| `Source Document` | Enum |  | Kaynak belge | 25 |
| `Source Code` | Code | 10 | Kaynak kodu | 26 |
| `Reason Code` | Code | 10 | Neden kodu | 29 |
| `No. Series` | Code | 20 | Numara serisi | 33 |
| `Bin Type Code` | Code | 10 | Raf türü kodu | 35 |
| `Cubage` | Decimal |  | Hacim | 40 |
| `Weight` | Decimal |  | Ağırlık | 41 |
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 45 |
| `Whse. Document No.` | Code | 20 | Depo belgesi numarası | 50 |
| `Whse. Document Type` | Enum |  | Depo belgesi türü (0 Depo günlüğü, 1 Mal girişi, 2 Sevkiyat, 3 Depo içi yerleştirme, 4 Depo içi toplama, 5 Üretim, 6 Depo sayımı, 7 boş, 8 Montaj, 9 Proje) | 51 |
| `Whse. Document Line No.` | Integer |  | Depo belgesi satır numarası | 52 |
| `Entry Type` | Option |  | Hareket türü (0 Eksi düzeltme, 1 Artı düzeltme, 2 Taşıma) | 55 |
| `Reference Document` | Enum |  | Referans belge | 60 |
| `Reference No.` | Code | 20 | Referans numarası (barkod burada durur) | 61 |
| `User ID` | Code | 50 | Kullanıcı | 67 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6503 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Phys Invt Counting Period Code` | Code | 10 | Dönemsel sayım kodu | 7380 |
| `Phys Invt Counting Period Type` | Option |  | Sayım döneminin türü (0 boş, 1 Stok, 2 Stok tutma birimi) | 7381 |
| `Dedicated` | Boolean |  | Özel amaca ayrılmış | 7382 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Warehouse Register No.` | [`Warehouse Register`](#warehouse-register) | No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](08-stok.md#phys-invt-counting-period) | Code ile eşleşir |

## Bin

Raflar (depo adresleri)

> Tablo numarası 7354. SQL adı: Business Central'da `[ŞİRKET ADI$Bin$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bin]`.

**Birincil anahtar:** `Location Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 4 |
| `Adjustment Bin` | Boolean |  | Düzeltme rafı; FlowField, SQL'de yok, kaynağı Location | 5 |
| `Bin Type Code` | Code | 10 | Raf türü kodu | 10 |
| `Warehouse Class Code` | Code | 10 | Depo sınıfı kodu | 11 |
| `Block Movement` | Option |  | Hareket engeli (0 boş, 1 Giriş, 2 Çıkış, 3 Hepsi) | 12 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 20 |
| `Bin Ranking` | Integer |  | Raf sıralaması | 21 |
| `Maximum Cubage` | Decimal |  | En çok hacim | 22 |
| `Maximum Weight` | Decimal |  | En çok ağırlık | 23 |
| `Empty` | Boolean |  | Boş | 30 |
| `Item Filter` | Code | 20 | Stok süzgeci; FlowFilter, SQL'de yok | 32 |
| `Variant Filter` | Code | 10 | Varyant süzgeci; FlowFilter, SQL'de yok | 33 |
| `Default` | Boolean |  | Varsayılan; FlowField, SQL'de yok, kaynağı Bin Content | 34 |
| `Cross-Dock Bin` | Boolean |  | Çapraz sevkiyat rafı | 40 |
| `Dedicated` | Boolean |  | Özel amaca ayrılmış | 41 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Code ile eşleşir |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Code ile eşleşir |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Code ile eşleşir |

## Bin Content

Raf içeriği: stokun rafla ilişkisi, en az ve en çok miktarı

> Tablo numarası 7302. SQL adı: Business Central'da `[ŞİRKET ADI$Bin Content$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bin Content]`.

> Rafın miktarı FlowField'dır, `Warehouse Entry` tablosundan hesaplanır.

**Birincil anahtar:** `Location Code`, `Bin Code`, `Item No.`, `Variant Code`, `Unit of Measure Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 1 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 2 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 3 |
| `Item No.` | Code | 20 | Stok numarası | 4 |
| `Bin Type Code` | Code | 10 | Raf türü kodu | 10 |
| `Warehouse Class Code` | Code | 10 | Depo sınıfı kodu | 11 |
| `Block Movement` | Option |  | Hareket engeli (0 boş, 1 Giriş, 2 Çıkış, 3 Hepsi) | 12 |
| `Min. Qty.` | Decimal |  | En az miktar | 15 |
| `Max. Qty.` | Decimal |  | En çok miktar | 16 |
| `Bin Ranking` | Integer |  | Raf sıralaması | 21 |
| `Quantity` | Decimal |  | Miktar; FlowField, SQL'de yok, kaynağı Warehouse Entry | 26 |
| `Pick Qty.` | Decimal |  | Toplama miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 29 |
| `Neg. Adjmt. Qty.` | Decimal |  | Eksi düzeltme miktarı; FlowField, SQL'de yok, kaynağı Warehouse Journal Line | 30 |
| `Put-away Qty.` | Decimal |  | Yerleştirme miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 31 |
| `Pos. Adjmt. Qty.` | Decimal |  | Artı düzeltme miktarı; FlowField, SQL'de yok, kaynağı Warehouse Journal Line | 32 |
| `Fixed` | Boolean |  | Sabit raf | 37 |
| `Cross-Dock Bin` | Boolean |  | Çapraz sevkiyat rafı | 40 |
| `Default` | Boolean |  | Varsayılan | 41 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Entry | 50 |
| `Pick Quantity (Base)` | Decimal |  | Toplama miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 51 |
| `Negative Adjmt. Qty. (Base)` | Decimal |  | Eksi düzeltme miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Journal Line | 52 |
| `Put-away Quantity (Base)` | Decimal |  | Yerleştirme miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 53 |
| `Positive Adjmt. Qty. (Base)` | Decimal |  | Artı düzeltme miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Journal Line | 54 |
| `ATO Components Pick Qty.` | Decimal |  | Siparişe montaj bileşenlerinin toplama miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 55 |
| `ATO Components Pick Qty (Base)` | Decimal |  | Siparişe montaj bileşenlerinin toplama miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 56 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Lot No. Filter` | Code | 50 | Lot numarası süzgeci; FlowFilter, SQL'de yok | 6500 |
| `Serial No. Filter` | Code | 50 | Seri numarası süzgeci; FlowFilter, SQL'de yok | 6501 |
| `Package No. Filter` | Code | 50 | Paket numarası süzgeci; FlowFilter, SQL'de yok | 6515 |
| `Dedicated` | Boolean |  | Özel amaca ayrılmış | 6502 |
| `Unit of Measure Filter` | Code | 10 | Ölçü birimi süzgeci; FlowFilter, SQL'de yok | 6503 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Code ile eşleşir |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |

## Bin Type

Raf türleri

> Tablo numarası 7303. SQL adı: Business Central'da `[ŞİRKET ADI$Bin Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bin Type]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Receive` | Boolean |  | Mal kabul için | 10 |
| `Ship` | Boolean |  | Sevkiyat için | 11 |
| `Put Away` | Boolean |  | Yerleştirme için | 12 |
| `Pick` | Boolean |  | Toplama için | 13 |

## Bin Template

Raf oluşturma şablonları

> Tablo numarası 7335. SQL adı: Business Central'da `[ŞİRKET ADI$Bin Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bin Template]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 4 |
| `Bin Description` | Text | 50 | Raf açıklaması | 5 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 6 |
| `Bin Type Code` | Code | 10 | Raf türü kodu | 10 |
| `Warehouse Class Code` | Code | 10 | Depo sınıfı kodu | 11 |
| `Block Movement` | Option |  | Hareket engeli (0 boş, 1 Giriş, 2 Çıkış, 3 Hepsi) | 12 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 20 |
| `Bin Ranking` | Integer |  | Raf sıralaması | 21 |
| `Maximum Cubage` | Decimal |  | En çok hacim | 22 |
| `Maximum Weight` | Decimal |  | En çok ağırlık | 23 |
| `Dedicated` | Boolean |  | Özel amaca ayrılmış | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Code ile eşleşir |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Code ile eşleşir |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Code ile eşleşir |

## Zone

Depo bölgeleri

> Tablo numarası 7300. SQL adı: Business Central'da `[ŞİRKET ADI$Zone$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Zone]`.

**Birincil anahtar:** `Location Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Bin Type Code` | Code | 10 | Raf türü kodu | 10 |
| `Warehouse Class Code` | Code | 10 | Depo sınıfı kodu | 11 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 20 |
| `Zone Ranking` | Integer |  | Bölge sıralaması | 21 |
| `Cross-Dock Bin Zone` | Boolean |  | Çapraz sevkiyat bölgesi | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Code ile eşleşir |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Code ile eşleşir |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Code ile eşleşir |

## Warehouse Class

Depo sınıfları (soğuk, tehlikeli vb.)

> Tablo numarası 7304. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Class$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Class]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Special Equipment

Özel ekipmanlar (forklift vb.)

> Tablo numarası 7305. SQL adı: Business Central'da `[ŞİRKET ADI$Special Equipment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Special Equipment]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Warehouse Employee

Kullanıcıların yetkili olduğu lokasyonlar

> Tablo numarası 7301. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Employee$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Employee]`.

**Birincil anahtar:** `User ID`, `Location Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Code | 50 | Kullanıcı | 1 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 2 |
| `Default` | Boolean |  | Varsayılan | 4 |
| `ADCS User` | Code | 50 | El terminali (ADCS) kullanıcısı | 7710 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `ADCS User` | [`ADCS User`](#adcs-user) | Name ile eşleşir |

## Warehouse Setup

Depo kurulumu (tek satır)

> Tablo numarası 5769. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Whse. Receipt Nos.` | Code | 20 | Depo mal girişi numara serisi | 2 |
| `Whse. Put-away Nos.` | Code | 20 | Depo yerleştirme numara serisi | 3 |
| `Whse. Pick Nos.` | Code | 20 | Depo toplama numara serisi | 5 |
| `Whse. Ship Nos.` | Code | 20 | Depo sevkiyatı numara serisi | 6 |
| `Registered Whse. Pick Nos.` | Code | 20 | Kaydedilmiş toplama numara serisi | 7 |
| `Registered Whse. Put-away Nos.` | Code | 20 | Kaydedilmiş yerleştirme numara serisi | 10 |
| `Require Receive` | Boolean |  | Depo mal girişi belgesi zorunlu | 13 |
| `Require Put-away` | Boolean |  | Yerleştirme belgesi zorunlu | 14 |
| `Require Pick` | Boolean |  | Toplama belgesi zorunlu | 15 |
| `Require Shipment` | Boolean |  | Depo sevkiyat belgesi zorunlu | 16 |
| `Receipt Posting Policy` | Option |  | Mal girişi kayıt kuralı (0 Kayıt hataları işlenmez, 1 İlk hatada dur ve göster) | 18 |
| `Shipment Posting Policy` | Option |  | Sevkiyat kayıt kuralı (0 Kayıt hataları işlenmez, 1 İlk hatada dur ve göster) | 19 |
| `Last Whse. Posting Ref. Seq.` | Code | 40 | Son depo kayıt referans sırası | 20 |
| `Copy Item Descr. to Entries` | Boolean |  | Stok açıklamasını hareketlere kopyala | 51 |
| `Posted Whse. Receipt Nos.` | Code | 20 | Kaydedilmiş depo girişi numara serisi | 7301 |
| `Posted Whse. Shipment Nos.` | Code | 20 | Kaydedilmiş depo sevkiyatı numara serisi | 7303 |
| `Whse. Internal Put-away Nos.` | Code | 20 | Depo içi yerleştirme numara serisi | 7304 |
| `Whse. Internal Pick Nos.` | Code | 20 | Depo içi toplama numara serisi | 7306 |
| `Whse. Movement Nos.` | Code | 20 | Depo taşıma numara serisi | 7308 |
| `Registered Whse. Movement Nos.` | Code | 20 | Kaydedilmiş taşıma numara serisi | 7309 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Whse. Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Whse. Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Whse. Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Whse. Ship Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Registered Whse. Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Registered Whse. Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Whse. Receipt Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posted Whse. Shipment Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Whse. Internal Put-away Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Whse. Internal Pick Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Whse. Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Registered Whse. Movement Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Warehouse Receipt Header

Açık depo mal girişi başlıkları

> Tablo numarası 7316. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Receipt Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 2 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 3 |
| `Assignment Date` | Date |  | Atama tarihi | 4 |
| `Assignment Time` | Time |  | Atama saati | 5 |
| `Sorting Method` | Enum |  | Sıralama yöntemi (0 Yok, 1 Stok, 2 Belge, 3 Raf, 4 Vade tarihi, 5 Sevk adresi) | 6 |
| `No. Series` | Code | 20 | Numara serisi | 7 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 8 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 9 |
| `Document Status` | Option |  | Belge durumu (0 boş, 1 Kısmen teslim alındı, 2 Tamamen teslim alındı) | 10 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 11 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 12 |
| `Vendor Shipment No.` | Code | 35 | Satıcının sevkiyat (irsaliye) numarası | 13 |
| `Cross-Dock Zone Code` | Code | 10 | Çapraz sevkiyat bölgesi kodu | 16 |
| `Cross-Dock Bin Code` | Code | 20 | Çapraz sevkiyat rafı kodu | 17 |
| `Create Posted Header` | Boolean |  | Kaydedilmiş başlık oluştur | 50 |
| `Receiving No.` | Code | 20 | Oluşacak mal girişi numarası | 51 |
| `Last Receiving No.` | Code | 20 | Son mal girişi numarası | 62 |
| `Receiving No. Series` | Code | 20 | Mal girişi numara serisi | 63 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Cross-Dock Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Cross-Dock Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Cross-Dock Zone Code = '' iken |
| `Last Receiving No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | No. ile eşleşir |
| `Receiving No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Warehouse Receipt Line

Açık depo mal girişi satırları

> Tablo numarası 7317. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Receipt Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Source Type` | Integer |  | Kaynak türü | 3 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 4 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 10 |
| `Shelf No.` | Code | 10 | Raf numarası | 11 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 12 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 16 |
| `Qty. Outstanding` | Decimal |  | Bekleyen miktar | 19 |
| `Qty. Outstanding (Base)` | Decimal |  | Bekleyen miktar (temel birimde) | 20 |
| `Qty. to Receive` | Decimal |  | Teslim alınacak miktar | 21 |
| `Qty. to Receive (Base)` | Decimal |  | Teslim alınacak miktar (temel birimde) | 22 |
| `Qty. Received` | Decimal |  | Teslim alınan miktar | 23 |
| `Qty. Received (Base)` | Decimal |  | Teslim alınan miktar (temel birimde) | 24 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 29 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 30 |
| `Variant Code` | Code | 10 | Varyant kodu | 31 |
| `Description` | Text | 100 | Açıklama | 32 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 33 |
| `Status` | Option |  | Durum (0 boş, 1 Kısmen teslim alındı, 2 Tamamen teslim alındı) | 34 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 35 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `Starting Date` | Date |  | Başlangıç tarihi | 37 |
| `Cubage` | Decimal |  | Hacim | 38 |
| `Weight` | Decimal |  | Ağırlık | 39 |
| `Not upd. by Src. Doc. Post.` | Boolean |  | Kaynak belge kaydıyla güncellenmedi | 48 |
| `Posting from Whse. Ref.` | Integer |  | Kayıt depodan yapılıyor | 49 |
| `Qty. to Cross-Dock` | Decimal |  | Çapraz sevk edilecek miktar | 50 |
| `Qty. to Cross-Dock (Base)` | Decimal |  | Çapraz sevk edilecek miktar (temel birimde) | 51 |
| `Cross-Dock Zone Code` | Code | 10 | Çapraz sevkiyat bölgesi kodu | 52 |
| `Cross-Dock Bin Code` | Code | 20 | Çapraz sevkiyat rafı kodu | 53 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 55 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 56 |
| `Over-Receipt Quantity` | Decimal |  | Fazla teslim alınan miktar | 8509 |
| `Over-Receipt Code` | Code | 20 | Fazla teslim alma kodu | 8510 |
| `Subc. Purchase Line Type` | Enum |  | Satınalma satırının fason türü; Subcontracting eklentisi | 20549 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Cross-Dock Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Cross-Dock Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Cross-Dock Zone Code = '' iken |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Code ile eşleşir |

## Posted Whse. Receipt Header

Kaydedilmiş depo mal girişi başlıkları

> Tablo numarası 7318. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Whse_ Receipt Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Whse_ Receipt Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 2 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 3 |
| `Assignment Date` | Date |  | Atama tarihi | 4 |
| `Assignment Time` | Time |  | Atama saati | 5 |
| `No. Series` | Code | 20 | Numara serisi | 7 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 8 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 9 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 11 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 12 |
| `Vendor Shipment No.` | Code | 35 | Satıcının sevkiyat (irsaliye) numarası | 13 |
| `Whse. Receipt No.` | Code | 20 | Depo mal girişi numarası | 14 |
| `Document Status` | Option |  | Belge durumu (0 boş, 1 Kısmen yerleştirildi, 2 Tamamen yerleştirildi) | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |

## Posted Whse. Receipt Line

Kaydedilmiş depo mal girişi satırları

> Tablo numarası 7319. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Whse_ Receipt Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Whse_ Receipt Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Source Type` | Integer |  | Kaynak türü | 3 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 4 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 10 |
| `Shelf No.` | Code | 10 | Raf numarası | 11 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 12 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 16 |
| `Qty. Put Away` | Decimal |  | Yerleştirilen miktar | 25 |
| `Qty. Put Away (Base)` | Decimal |  | Yerleştirilen miktar (temel birimde) | 26 |
| `Put-away Qty.` | Decimal |  | Yerleştirme miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 27 |
| `Put-away Qty. (Base)` | Decimal |  | Yerleştirme miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 28 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 29 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 30 |
| `Variant Code` | Code | 10 | Varyant kodu | 31 |
| `Description` | Text | 100 | Açıklama | 32 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 33 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `Starting Date` | Date |  | Başlangıç tarihi | 37 |
| `Qty. Cross-Docked` | Decimal |  | Çapraz sevk edilen miktar | 50 |
| `Qty. Cross-Docked (Base)` | Decimal |  | Çapraz sevk edilen miktar (temel birimde) | 51 |
| `Cross-Dock Zone Code` | Code | 10 | Çapraz sevkiyat bölgesi kodu | 52 |
| `Cross-Dock Bin Code` | Code | 20 | Çapraz sevkiyat rafı kodu | 53 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 55 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 56 |
| `Posted Source Document` | Enum |  | Kaydedilmiş kaynak belge (0 boş, 1 Kaydedilmiş giriş, 3 Kaydedilmiş iade girişi, 5 Kaydedilmiş sevkiyat, 7 Kaydedilmiş iade sevkiyatı, 9 Kaydedilmiş transfer girişi, 10 Kaydedilmiş transfer sevkiyatı) | 60 |
| `Posted Source No.` | Code | 20 | Kaydedilmiş kaynak numarası | 61 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 62 |
| `Vendor Shipment No.` | Code | 35 | Satıcının sevkiyat (irsaliye) numarası | 63 |
| `Whse. Receipt No.` | Code | 20 | Depo mal girişi numarası | 64 |
| `Whse Receipt Line No.` | Integer |  | Depo mal girişi satır numarası | 65 |
| `Status` | Option |  | Durum (0 boş, 1 Kısmen yerleştirildi, 2 Tamamen yerleştirildi) | 66 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6503 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Subc. Purchase Line Type` | Enum |  | Satınalma satırının fason türü; Subcontracting eklentisi | 20549 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Cross-Dock Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Cross-Dock Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code |

## Warehouse Shipment Header

Açık depo sevkiyatı başlıkları

> Tablo numarası 7320. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Shipment Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 2 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 3 |
| `Assignment Date` | Date |  | Atama tarihi | 4 |
| `Assignment Time` | Time |  | Atama saati | 5 |
| `Sorting Method` | Enum |  | Sıralama yöntemi (0 Yok, 1 Stok, 2 Belge, 3 Raf, 4 Vade tarihi, 5 Destination) | 6 |
| `No. Series` | Code | 20 | Numara serisi | 7 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 11 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 12 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 13 |
| `Document Status` | Enum |  | Belge durumu (0 boş, 1 Kısmen toplandı, 2 Kısmen sevk edildi, 3 Tamamen toplandı, 4 Tamamen sevk edildi) | 34 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 39 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 41 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 42 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 43 |
| `Shipment Date` | Date |  | Sevk tarihi | 45 |
| `Completely Picked` | Boolean |  | Tamamı toplandı; FlowField, SQL'de yok, kaynağı Warehouse Shipment Line | 46 |
| `Status` | Option |  | Durum (0 Açık, 1 Serbest bırakıldı) | 47 |
| `External Document No.` | Code | 35 | Dış belge numarası | 48 |
| `Create Posted Header` | Boolean |  | Kaydedilmiş başlık oluştur | 50 |
| `Shipping No.` | Code | 20 | Oluşacak sevkiyat numarası | 61 |
| `Last Shipping No.` | Code | 20 | Son sevkiyat numarası | 62 |
| `Shipping No. Series` | Code | 20 | Sevkiyat numara serisi | 63 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Last Shipping No.` | [`Posted Whse. Shipment Header`](#posted-whse-shipment-header) | No. ile eşleşir |
| `Shipping No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Warehouse Shipment Line

Açık depo sevkiyatı satırları

> Tablo numarası 7321. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Shipment Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Source Type` | Integer |  | Kaynak türü | 3 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 4 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 10 |
| `Shelf No.` | Code | 10 | Raf numarası | 11 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 12 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 16 |
| `Qty. Outstanding` | Decimal |  | Bekleyen miktar | 19 |
| `Qty. Outstanding (Base)` | Decimal |  | Bekleyen miktar (temel birimde) | 20 |
| `Qty. to Ship` | Decimal |  | Sevk edilecek miktar | 21 |
| `Qty. to Ship (Base)` | Decimal |  | Sevk edilecek miktar (temel birimde) | 22 |
| `Qty. Picked` | Decimal |  | Toplanan miktar | 23 |
| `Qty. Picked (Base)` | Decimal |  | Toplanan miktar (temel birimde) | 24 |
| `Qty. Shipped` | Decimal |  | Sevk edilen miktar | 25 |
| `Qty. Shipped (Base)` | Decimal |  | Sevk edilen miktar (temel birimde) | 26 |
| `Pick Qty.` | Decimal |  | Toplama miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 27 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 28 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 29 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 30 |
| `Variant Code` | Code | 10 | Varyant kodu | 31 |
| `Description` | Text | 100 | Açıklama | 32 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 33 |
| `Status` | Enum |  | Durum (0 boş, 1 Kısmen toplandı, 2 Kısmen sevk edildi, 3 Tamamen toplandı, 4 Tamamen sevk edildi) | 34 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 35 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 39 |
| `Destination No.` | Code | 20 | Varış numarası | 40 |
| `Cubage` | Decimal |  | Hacim | 41 |
| `Weight` | Decimal |  | Ağırlık | 42 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 44 |
| `Shipment Date` | Date |  | Sevk tarihi | 45 |
| `Completely Picked` | Boolean |  | Tamamı toplandı | 46 |
| `Not upd. by Src. Doc. Post.` | Boolean |  | Kaynak belge kaydıyla güncellenmedi | 48 |
| `Posting from Whse. Ref.` | Integer |  | Kayıt depodan yapılıyor | 49 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 50 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 51 |
| `Assemble to Order` | Boolean |  | Siparişe montaj | 900 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |

## Posted Whse. Shipment Header

Kaydedilmiş depo sevkiyatı başlıkları

> Tablo numarası 7322. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Whse_ Shipment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Whse_ Shipment Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 2 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 3 |
| `Assignment Date` | Date |  | Atama tarihi | 4 |
| `Assignment Time` | Time |  | Atama saati | 5 |
| `No. Series` | Code | 20 | Numara serisi | 7 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 11 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 12 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 13 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 39 |
| `Shipment Date` | Date |  | Sevk tarihi | 40 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 41 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 42 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 43 |
| `Whse. Shipment No.` | Code | 20 | Depo sevkiyatı numarası | 45 |
| `External Document No.` | Code | 35 | Dış belge numarası | 48 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |

## Posted Whse. Shipment Line

Kaydedilmiş depo sevkiyatı satırları

> Tablo numarası 7323. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Whse_ Shipment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Whse_ Shipment Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Source Type` | Integer |  | Kaynak türü | 3 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 4 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 10 |
| `Shelf No.` | Code | 10 | Raf numarası | 11 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 12 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 16 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 29 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 30 |
| `Variant Code` | Code | 10 | Varyant kodu | 31 |
| `Description` | Text | 100 | Açıklama | 32 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 33 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 39 |
| `Destination No.` | Code | 20 | Varış numarası | 40 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 44 |
| `Shipment Date` | Date |  | Sevk tarihi | 45 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 50 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 51 |
| `Posted Source Document` | Enum |  | Kaydedilmiş kaynak belge (0 boş, 1 Kaydedilmiş giriş, 3 Kaydedilmiş iade girişi, 5 Kaydedilmiş sevkiyat, 7 Kaydedilmiş iade sevkiyatı, 9 Kaydedilmiş transfer girişi, 10 Kaydedilmiş transfer sevkiyatı) | 60 |
| `Posted Source No.` | Code | 20 | Kaydedilmiş kaynak numarası | 61 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 62 |
| `Whse. Shipment No.` | Code | 20 | Depo sevkiyatı numarası | 63 |
| `Whse Shipment Line No.` | Integer |  | Depo sevkiyatı satır numarası | 64 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |

## Warehouse Activity Header

Açık yerleştirme, toplama ve taşıma başlıkları

> Tablo numarası 5766. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Activity Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Activity Header]`.

**Birincil anahtar:** `Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 boş, 1 Yerleştirme, 2 Toplama, 3 Taşıma, 4 Stok yerleştirme, 5 Stok toplama, 6 Stok taşıma) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 4 |
| `Assignment Date` | Date |  | Atama tarihi | 5 |
| `Assignment Time` | Time |  | Atama saati | 6 |
| `Sorting Method` | Enum |  | Sıralama yöntemi (0 Yok, 1 Stok, 2 Belge, 3 Raf, 4 Vade tarihi, 5 Sevk adresi, 6 Raf sıralaması, 7 İşlem türü) | 7 |
| `No. Series` | Code | 20 | Numara serisi | 9 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 10 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 12 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 13 |
| `Source Type Filter` | Integer |  | Kaynak türü süzgeci; FlowFilter, SQL'de yok | 14 |
| `Source Subtype Filter` | Option |  | Kaynak alt türü (belge türü) süzgeci; FlowFilter, SQL'de yok | 15 |
| `Source No. Filter` | Code | 250 | Kaynak numarası süzgeci; FlowFilter, SQL'de yok | 16 |
| `Location Filter` | Code | 250 | Lokasyon süzgeci; FlowFilter, SQL'de yok | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Registering No.` | Code | 20 | Oluşacak kayıt numarası | 61 |
| `Last Registering No.` | Code | 20 | Son kayıt numarası | 62 |
| `Registering No. Series` | Code | 20 | Kayıt numara serisi | 63 |
| `Date of Last Printing` | Date |  | Son yazdırma tarihi | 7303 |
| `Time of Last Printing` | Time |  | Son yazdırma saati | 7304 |
| `Breakbulk Filter` | Boolean |  | Koli bozma süzgeci | 7305 |
| `Source No.` | Code | 20 | Kaynak numarası | 7306 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 7307 |
| `Source Type` | Integer |  | Kaynak türü | 7308 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 7309 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 7310 |
| `Destination No.` | Code | 20 | Varış numarası | 7311 |
| `External Document No.` | Code | 35 | Dış belge numarası | 7312 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 7313 |
| `Shipment Date` | Date |  | Sevk tarihi | 7314 |
| `External Document No.2` | Code | 35 | İkinci dış belge numarası | 7315 |
| `Do Not Fill Qty. to Handle` | Boolean |  | İşlenecek miktarı doldurma | 7316 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Last Registering No.` | [`Registered Whse. Activity Hdr.`](#registered-whse-activity-hdr) | No. ile eşleşir; Type = Put-away iken |
| `Registering No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |

## Warehouse Activity Line

Açık yerleştirme, toplama ve taşıma satırları

> Tablo numarası 5767. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Activity Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Activity Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `Activity Type`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Activity Type` | Enum |  | Faaliyet türü (0 boş, 1 Yerleştirme, 2 Toplama, 3 Taşıma, 4 Stok yerleştirme, 5 Stok toplama, 6 Stok taşıma) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Source Type` | Integer |  | Kaynak türü | 4 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 5 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Subline No.` | Integer |  | Kaynak alt satır numarası | 8 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 11 |
| `Shelf No.` | Code | 10 | Raf numarası | 12 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Variant Code` | Code | 10 | Varyant kodu | 15 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 16 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 17 |
| `Description` | Text | 100 | Açıklama | 18 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 19 |
| `Quantity` | Decimal |  | Miktar | 20 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 21 |
| `Qty. Outstanding` | Decimal |  | Bekleyen miktar | 24 |
| `Qty. Outstanding (Base)` | Decimal |  | Bekleyen miktar (temel birimde) | 25 |
| `Qty. to Handle` | Decimal |  | İşlenecek miktar | 26 |
| `Qty. to Handle (Base)` | Decimal |  | İşlenecek miktar (temel birimde) | 27 |
| `Qty. Handled` | Decimal |  | İşlenen miktar | 28 |
| `Qty. Handled (Base)` | Decimal |  | İşlenen miktar (temel birimde) | 29 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 31 |
| `Due Date` | Date |  | Vade tarihi | 34 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 39 |
| `Destination No.` | Code | 20 | Varış numarası | 40 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 42 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 43 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 44 |
| `Starting Date` | Date |  | Başlangıç tarihi | 47 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 50 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 51 |
| `Assemble to Order` | Boolean |  | Siparişe montaj | 900 |
| `ATO Component` | Boolean |  | Siparişe montaj bileşeni | 901 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6503 |
| `Serial No. Blocked` | Boolean |  | Seri numarası bloke; FlowField, SQL'de yok, kaynağı Serial No. Information | 6504 |
| `Lot No. Blocked` | Boolean |  | Lot numarası bloke; FlowField, SQL'de yok, kaynağı Lot No. Information | 6505 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 7300 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 7301 |
| `Action Type` | Enum |  | İşlem türü (0 boş, 1 Al, 2 Koy) | 7305 |
| `Whse. Document Type` | Enum |  | Depo belgesi türü (0 boş, 1 Mal girişi, 2 Sevkiyat, 3 Depo içi yerleştirme, 4 Depo içi toplama, 5 Üretim, 6 Taşıma çalışma sayfası, 8 Montaj, 9 Proje) | 7306 |
| `Whse. Document No.` | Code | 20 | Depo belgesi numarası | 7307 |
| `Whse. Document Line No.` | Integer |  | Depo belgesi satır numarası | 7308 |
| `Bin Ranking` | Integer |  | Raf sıralaması | 7309 |
| `Cubage` | Decimal |  | Hacim | 7310 |
| `Weight` | Decimal |  | Ağırlık | 7311 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 7312 |
| `Bin Type Code` | Code | 10 | Raf türü kodu | 7313 |
| `Breakbulk No.` | Integer |  | Koli bozma numarası | 7314 |
| `Original Breakbulk` | Boolean |  | İlk koli bozma satırı | 7315 |
| `Breakbulk` | Boolean |  | Koli bozma | 7316 |
| `Cross-Dock Information` | Option |  | Çapraz sevkiyat bilgisi (0 boş, 1 Doğrudan sevk edilecek stoklar, 2 Bir kısmı doğrudan sevk edildi) | 7317 |
| `Dedicated` | Boolean |  | Özel amaca ayrılmış | 7318 |
| `Over-Receipt Quantity` | Decimal |  | Fazla teslim alınan miktar | 7319 |
| `Over-Receipt Code` | Code | 20 | Fazla teslim alma kodu | 7320 |
| `Warehouse Reason Code` | Code | 10 | Depo neden kodu | 7321 |
| `Subc. Purchase Line Type` | Enum |  | Satınalma satırının fason türü; Subcontracting eklentisi | 20549 |
| `Subc. Transfer WIP Item` | Boolean |  | Yarı mamulü fasoncuya gönder; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Whse. Document No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Receipt iken |
| `Whse. Document No.` | [`Warehouse Shipment Header`](#warehouse-shipment-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Shipment iken |
| `Whse. Document No.` | [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Internal Put-away iken |
| `Whse. Document No.` | [`Whse. Internal Pick Header`](#whse-internal-pick-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Internal Pick iken |
| `Whse. Document No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Assembly iken |
| `Whse. Document No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Job iken |
| `Whse. Document No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Production iken |
| `Whse. Document Line No.` | [`Posted Whse. Receipt Line`](#posted-whse-receipt-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Receipt iken |
| `Whse. Document Line No.` | [`Warehouse Shipment Line`](#warehouse-shipment-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Shipment iken |
| `Whse. Document Line No.` | [`Whse. Internal Put-away Line`](#whse-internal-put-away-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Internal Put-away iken |
| `Whse. Document Line No.` | [`Whse. Internal Pick Line`](#whse-internal-pick-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Internal Pick iken |
| `Whse. Document Line No.` | [`Assembly Line`](10-uretim.md#assembly-line) | Line No. ile eşleşir; Document No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Assembly iken |
| `Whse. Document Line No.` | [`Job Planning Line`](12-proje-kaynak.md#job-planning-line) | Job Contract Entry No. ile eşleşir; Job No. = Whse. Document No.; Job Contract Entry No. = Whse. Document Line No.; Whse. Document Type = Job iken |
| `Whse. Document Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = No.; Line No. = Line No.; Whse. Document Type = Production iken |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Code ile eşleşir |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Code ile eşleşir |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Code ile eşleşir |
| `Warehouse Reason Code` | [`Warehouse Reason Code`](#warehouse-reason-code) | Code ile eşleşir |

## Registered Whse. Activity Hdr.

Kaydedilmiş yerleştirme, toplama ve taşıma başlıkları

> Tablo numarası 5772. SQL adı: Business Central'da `[ŞİRKET ADI$Registered Whse_ Activity Hdr_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Registered Whse_ Activity Hdr_]`.

**Birincil anahtar:** `Type`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 boş, 1 Yerleştirme, 2 Toplama, 3 Taşıma, 4 Stok yerleştirme, 5 Stok toplama, 6 Stok taşıma) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 4 |
| `Assignment Date` | Date |  | Atama tarihi | 5 |
| `Assignment Time` | Time |  | Atama saati | 6 |
| `Sorting Method` | Enum |  | Sıralama yöntemi (0 Yok, 1 Stok, 2 Belge, 3 Raf, 4 Vade tarihi, 5 Sevk adresi, 6 Raf sıralaması, 7 İşlem türü) | 7 |
| `Registering Date` | Date |  | Depo kayıt tarihi | 8 |
| `No. Series` | Code | 20 | Numara serisi | 9 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 10 |
| `Whse. Activity No.` | Code | 20 | Depo faaliyeti numarası | 11 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Registered Whse. Activity Line

Kaydedilmiş yerleştirme, toplama ve taşıma satırları

> Tablo numarası 5773. SQL adı: Business Central'da `[ŞİRKET ADI$Registered Whse_ Activity Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Registered Whse_ Activity Line]`.

**Birincil anahtar:** `Activity Type`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Activity Type` | Enum |  | Faaliyet türü (0 boş, 1 Yerleştirme, 2 Toplama, 3 Taşıma, 4 Stok yerleştirme, 5 Stok toplama, 6 Stok taşıma) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Source Type` | Integer |  | Kaynak türü | 4 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 5 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Subline No.` | Integer |  | Kaynak alt satır numarası | 8 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 11 |
| `Shelf No.` | Code | 10 | Raf numarası | 12 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Variant Code` | Code | 10 | Varyant kodu | 15 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 16 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 17 |
| `Description` | Text | 100 | Açıklama | 18 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 19 |
| `Quantity` | Decimal |  | Miktar | 20 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 21 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 31 |
| `Due Date` | Date |  | Vade tarihi | 34 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 39 |
| `Destination No.` | Code | 20 | Varış numarası | 40 |
| `Whse. Activity No.` | Code | 20 | Depo faaliyeti numarası | 41 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 42 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 43 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 44 |
| `Starting Date` | Date |  | Başlangıç tarihi | 47 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6503 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 7300 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 7301 |
| `Action Type` | Enum |  | İşlem türü (0 boş, 1 Al, 2 Koy) | 7305 |
| `Whse. Document Type` | Enum |  | Depo belgesi türü (0 boş, 1 Mal girişi, 2 Sevkiyat, 3 Depo içi yerleştirme, 4 Depo içi toplama, 5 Üretim, 6 Taşıma çalışma sayfası, 8 Montaj, 9 Proje) | 7306 |
| `Whse. Document No.` | Code | 20 | Depo belgesi numarası | 7307 |
| `Whse. Document Line No.` | Integer |  | Depo belgesi satır numarası | 7308 |
| `Cubage` | Decimal |  | Hacim | 7310 |
| `Weight` | Decimal |  | Ağırlık | 7311 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 7312 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = Zone Code; Action Type ≠ Take iken |
| `Bin Code` | [`Bin Content`](#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Zone Code = Zone Code; Action Type = Take iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Whse. Document No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Receipt iken |
| `Whse. Document No.` | [`Warehouse Shipment Header`](#warehouse-shipment-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Shipment iken |
| `Whse. Document No.` | [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Internal Put-away iken |
| `Whse. Document No.` | [`Whse. Internal Pick Header`](#whse-internal-pick-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Internal Pick iken |
| `Whse. Document No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Assembly iken |
| `Whse. Document No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Production iken |
| `Whse. Document Line No.` | [`Posted Whse. Receipt Line`](#posted-whse-receipt-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Receipt iken |
| `Whse. Document Line No.` | [`Warehouse Shipment Line`](#warehouse-shipment-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Shipment iken |
| `Whse. Document Line No.` | [`Whse. Internal Put-away Line`](#whse-internal-put-away-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Internal Put-away iken |
| `Whse. Document Line No.` | [`Whse. Internal Pick Line`](#whse-internal-pick-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Internal Pick iken |
| `Whse. Document Line No.` | [`Assembly Line`](10-uretim.md#assembly-line) | Line No. ile eşleşir; Document No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Assembly iken |
| `Whse. Document Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = No.; Line No. = Line No.; Whse. Document Type = Production iken |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Code ile eşleşir |

## Warehouse Request

Serbest bırakılan belgelerin depo istekleri

> Tablo numarası 5765. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Request$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Request]`.

**Birincil anahtar:** `Type`, `Location Code`, `Source Type`, `Source Subtype`, `Source No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Source Type` | Integer |  | Kaynak türü | 1 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 2 |
| `Source No.` | Code | 20 | Kaynak numarası | 3 |
| `Source Document` | Enum |  | Kaynak belge (1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 13 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 4 |
| `Document Status` | Option |  | Belge durumu (0 Açık, 1 Serbest bırakıldı) | 5 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 6 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 7 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 8 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 9 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 10 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 11 |
| `Destination No.` | Code | 20 | Varış numarası | 12 |
| `External Document No.` | Code | 35 | Dış belge numarası | 13 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 14 |
| `Shipment Date` | Date |  | Sevk tarihi | 15 |
| `Type` | Enum |  | Tür (0 Giriş, 1 Çıkış) | 19 |
| `Put-away / Pick No.` | Code | 20 | Yerleştirme/toplama numarası; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 20 |
| `Completely Handled` | Boolean |  | Tamamı işlendi | 41 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; No. = Source No.; Source Document = Sales Order iken |
| `Source No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; No. = Source No.; Source Document = Purchase Order iken |
| `Source No.` | [`Transfer Header`](08-stok.md#transfer-header) | No. ile eşleşir; No. = Source No.; Source Type = 5741 iken |
| `Source No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; No. = Source No.; Source Type = 167 iken |
| `Source No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; No. = Source No.; Source Type = 901 iken |
| `Source No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; No. = Source No.; Source Type = 5406 | 5407 iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | anahtarla eşleşir |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |

## Whse. Pick Request

Toplama istekleri

> Tablo numarası 7325. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Pick Request$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Pick Request]`.

**Birincil anahtar:** `Document Type`, `Document Subtype`, `Document No.`, `Location Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Sevkiyat, 1 Depo içi toplama, 2 Üretim, 3 Montaj, 4 Proje) | 1 |
| `Document Subtype` | Option |  | Belge alt türü | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 4 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 5 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 6 |
| `Status` | Option |  | Durum (0 Açık, 1 Serbest bırakıldı) | 7 |
| `Completely Picked` | Boolean |  | Tamamı toplandı | 8 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu; FlowField, SQL'de yok, kaynağı Warehouse Shipment Header | 9 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu; FlowField, SQL'de yok, kaynağı Warehouse Shipment Header | 10 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu; FlowField, SQL'de yok, kaynağı Warehouse Shipment Header | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Warehouse Shipment Header`](#warehouse-shipment-header) | No. ile eşleşir; Document Type = Shipment iken |
| `Document No.` | [`Whse. Internal Pick Header`](#whse-internal-pick-header) | No. ile eşleşir; Document Type = Internal Pick iken |
| `Document No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; Document Type = Job iken |
| `Document No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; Document Type = Document Subtype; Document Type = Assembly iken |
| `Document No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; Status = Document Subtype; Document Type = Production iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |

## Whse. Put-away Request

Yerleştirme istekleri

> Tablo numarası 7324. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Put-away Request$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Put-away Request]`.

**Birincil anahtar:** `Document Type`, `Document No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Type` | Enum |  | Belge türü (0 Mal girişi, 1 Depo içi yerleştirme, 2 Üretim) | 1 |
| `Document No.` | Code | 20 | Belge numarası | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 4 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 5 |
| `Completely Put Away` | Boolean |  | Tamamı yerleştirildi | 7 |
| `Status` | Option |  | Durum (0 Açık, 1 Serbest bırakıldı) | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | No. ile eşleşir; Document Type = Receipt iken |
| `Document No.` | [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | No. ile eşleşir; Document Type = Internal Put-away iken |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |

## Warehouse Journal Template

Depo günlüğü şablonları

> Tablo numarası 7309. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Journal Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Test Report ID` | Integer |  | Deneme raporu numarası | 5 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `Registering Report ID` | Integer |  | Kayıt raporu numarası | 7 |
| `Force Registering Report` | Boolean |  | Kayıt raporunu zorunlu yazdır | 8 |
| `Type` | Enum |  | Tür (0 Stok, 1 Sayım, 2 Yeniden sınıflama) | 9 |
| `Source Code` | Code | 10 | Kaynak kodu | 10 |
| `Reason Code` | Code | 10 | Neden kodu | 11 |
| `Test Report Caption` | Text | 250 | Deneme raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 15 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 16 |
| `Registering Report Caption` | Text | 250 | Kayıt raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 17 |
| `No. Series` | Code | 20 | Numara serisi | 19 |
| `Registering No. Series` | Code | 20 | Kayıt numara serisi | 20 |
| `Increment Batch Name` | Boolean |  | Grup adını artır | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Registering No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Warehouse Journal Batch

Depo günlüğü grupları

> Tablo numarası 7310. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Journal Batch]`.

**Birincil anahtar:** `Journal Template Name`, `Name`, `Location Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Reason Code` | Code | 10 | Neden kodu | 4 |
| `No. Series` | Code | 20 | Numara serisi | 5 |
| `Registering No. Series` | Code | 20 | Kayıt numara serisi | 6 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Template Type` | Enum |  | Şablon türü (0 Stok, 1 Sayım, 2 Yeniden sınıflama); FlowField, SQL'de yok, kaynağı Warehouse Journal Template | 21 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 7700 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Warehouse Journal Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Warehouse Journal Template`](#warehouse-journal-template) | Name ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Registering No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |

## Warehouse Journal Line

Kaydedilmemiş depo günlüğü satırları

> Tablo numarası 7311. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Journal Line]`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Location Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Registering Date` | Date |  | Depo kayıt tarihi | 4 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 5 |
| `From Zone Code` | Code | 10 | Çıkış bölgesi kodu | 6 |
| `From Bin Code` | Code | 20 | Çıkış rafı kodu | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Item No.` | Code | 20 | Stok numarası | 9 |
| `Quantity` | Decimal |  | Miktar | 10 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 11 |
| `Qty. (Absolute)` | Decimal |  | Mutlak miktar | 12 |
| `Qty. (Absolute, Base)` | Decimal |  | Mutlak miktar (temel birimde) | 13 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 14 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 15 |
| `Source Type` | Integer |  | Kaynak türü | 20 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 21 |
| `Source No.` | Code | 20 | Kaynak numarası | 22 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 23 |
| `Source Subline No.` | Integer |  | Kaynak alt satır numarası | 24 |
| `Source Document` | Enum |  | Kaynak belge | 25 |
| `Source Code` | Code | 10 | Kaynak kodu | 26 |
| `To Zone Code` | Code | 10 | Varış bölgesi kodu | 27 |
| `To Bin Code` | Code | 20 | Varış rafı kodu | 28 |
| `Reason Code` | Code | 10 | Neden kodu | 29 |
| `Registering No. Series` | Code | 20 | Kayıt numara serisi | 33 |
| `From Bin Type Code` | Code | 10 | Çıkış rafı türü kodu | 35 |
| `Cubage` | Decimal |  | Hacim | 40 |
| `Weight` | Decimal |  | Ağırlık | 41 |
| `Whse. Document No.` | Code | 20 | Depo belgesi numarası | 50 |
| `Whse. Document Type` | Enum |  | Depo belgesi türü (0 Depo günlüğü, 1 Mal girişi, 2 Sevkiyat, 3 Depo içi yerleştirme, 4 Depo içi toplama, 5 Üretim, 6 Depo sayımı, 7 boş, 8 Montaj, 9 Proje) | 51 |
| `Whse. Document Line No.` | Integer |  | Depo belgesi satır numarası | 52 |
| `Qty. (Calculated)` | Decimal |  | Hesaplanan miktar | 53 |
| `Qty. (Phys. Inventory)` | Decimal |  | Sayılan miktar | 54 |
| `Entry Type` | Option |  | Hareket türü (0 Eksi düzeltme, 1 Artı düzeltme, 2 Taşıma) | 55 |
| `Phys. Inventory` | Boolean |  | Sayım satırı | 56 |
| `Reference Document` | Enum |  | Referans belge | 60 |
| `Reference No.` | Code | 20 | Referans numarası (barkod burada durur) | 61 |
| `User ID` | Code | 50 | Kullanıcı | 67 |
| `Qty. (Calculated) (Base)` | Decimal |  | Hesaplanan miktar (temel birimde) | 68 |
| `Qty. (Phys. Inventory) (Base)` | Decimal |  | Sayılan miktar (temel birimde) | 69 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 5408 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 5409 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6503 |
| `New Serial No.` | Code | 50 | Yeni seri numarası | 6504 |
| `New Lot No.` | Code | 50 | Yeni lot numarası | 6505 |
| `New Expiration Date` | Date |  | Yeni son kullanma tarihi | 6506 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `New Package No.` | Code | 50 | Yeni paket numarası | 6516 |
| `Phys Invt Counting Period Code` | Code | 10 | Dönemsel sayım kodu | 7380 |
| `Phys Invt Counting Period Type` | Option |  | Sayım döneminin türü (0 boş, 1 Stok, 2 Stok tutma birimi) | 7381 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Warehouse Journal Template`](#warehouse-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Warehouse Journal Batch`](#warehouse-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `From Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `From Bin Code` | [`Bin Content`](#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Phys. Inventory = false iken; Item No. = '' iken; From Zone Code = '' iken |
| `From Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Phys. Inventory = true iken; From Zone Code = '' iken |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = '' iken |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `To Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `To Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; To Zone Code = '' iken |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Registering No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `From Bin Type Code` | [`Bin Type`](#bin-type) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Phys Invt Counting Period Code` | [`Phys. Invt. Counting Period`](08-stok.md#phys-invt-counting-period) | Code ile eşleşir |

## Warehouse Register

Depo kayıt defteri

> Tablo numarası 7313. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Register]`.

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
| `From Entry No.` | [`Warehouse Entry`](#warehouse-entry) | Entry No. ile eşleşir |
| `To Entry No.` | [`Warehouse Entry`](#warehouse-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Journal Batch Name` | [`Item Journal Batch`](08-stok.md#item-journal-batch) | Name ile eşleşir |

## Whse. Item Tracking Line

Depo belgelerindeki seri, lot ve paket satırları

> Tablo numarası 6550. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Item Tracking Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Item Tracking Line]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 4 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Source Type` | Integer |  | Kaynak türü | 10 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 11 |
| `Source ID` | Code | 20 | Kaynak belge numarası | 12 |
| `Source Batch Name` | Code | 10 | Kaynak grup adı | 13 |
| `Source Prod. Order Line` | Integer |  | Kaynak üretim emri satırı | 14 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası | 15 |
| `Serial No.` | Code | 50 | Seri numarası | 24 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 29 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 40 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 41 |
| `Qty. to Handle (Base)` | Decimal |  | İşlenecek miktar (temel birimde) | 50 |
| `Qty. to Invoice (Base)` | Decimal |  | Faturalanacak miktar (temel birimde) | 51 |
| `Quantity Handled (Base)` | Decimal |  | İşlenen miktar (temel birimde) | 52 |
| `Quantity Invoiced (Base)` | Decimal |  | Faturalanan miktar (temel birimde) | 53 |
| `Qty. to Handle` | Decimal |  | İşlenecek miktar | 60 |
| `Buffer Status` | Option |  | Geçici durum bilgisi (0 boş, 1 Değiştir) | 70 |
| `Buffer Status2` | Option |  | İkinci geçici durum bilgisi (0 boş, 1 Son kullanma tarihi kilitli) | 71 |
| `New Serial No.` | Code | 50 | Yeni seri numarası | 80 |
| `New Lot No.` | Code | 50 | Yeni lot numarası | 81 |
| `Source Type Filter` | Option |  | Kaynak türü süzgeci (0 boş, 1 Mal girişi, 2 Sevkiyat, 3 Depo içi yerleştirme, 4 Depo içi toplama, 5 Üretim, 6 Taşıma çalışma sayfası, 7 Montaj, 8 Proje); FlowFilter, SQL'de yok | 90 |
| `Qty. Registered (Base)` | Decimal |  | Kaydedilen miktar (temel birimde) | 91 |
| `Put-away Qty. (Base)` | Decimal |  | Yerleştirme miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 92 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 93 |
| `Created by Whse. Activity Line` | Boolean |  | Depo faaliyeti satırı oluşturdu | 94 |
| `Lot No.` | Code | 50 | Lot numarası | 5400 |
| `Variant Code` | Code | 10 | Varyant kodu | 5401 |
| `New Expiration Date` | Date |  | Yeni son kullanma tarihi | 6505 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `New Package No.` | Code | 50 | Yeni paket numarası | 6516 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Whse. Item Entry Relation

Depo belgesi ile stok hareketinin bağı

> Tablo numarası 6509. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Item Entry Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Item Entry Relation]`.

**Birincil anahtar:** `Item Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Item Entry No.` | Integer |  | Stok hareketi numarası | 1 |
| `Source Type` | Integer |  | Kaynak türü | 10 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 11 |
| `Source ID` | Code | 20 | Kaynak belge numarası | 12 |
| `Source Batch Name` | Code | 10 | Kaynak grup adı | 13 |
| `Source Prod. Order Line` | Integer |  | Kaynak üretim emri satırı | 14 |
| `Source Ref. No.` | Integer |  | Kaynak satır numarası | 15 |
| `Serial No.` | Code | 50 | Seri numarası | 20 |
| `Lot No.` | Code | 50 | Lot numarası | 21 |
| `Order No.` | Code | 20 | Sipariş numarası | 30 |
| `Order Line No.` | Integer |  | Sipariş satır numarası | 31 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item Entry No.` | [`Item Ledger Entry`](08-stok.md#item-ledger-entry) | Entry No. ile eşleşir |

## Whse. Worksheet Template

Depo çalışma sayfası şablonları

> Tablo numarası 7328. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Worksheet Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Worksheet Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Type` | Enum |  | Tür (0 Yerleştirme, 1 Toplama, 2 Taşıma) | 3 |
| `Page ID` | Integer |  | Sayfa numarası | 4 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 5 |

## Whse. Worksheet Name

Depo çalışma sayfası adları

> Tablo numarası 7327. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Worksheet Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Worksheet Name]`.

**Birincil anahtar:** `Worksheet Template Name`, `Name`, `Location Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Template Type` | Enum |  | Şablon türü (0 Yerleştirme, 1 Toplama, 2 Taşıma); FlowField, SQL'de yok, kaynağı Whse. Worksheet Template | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Whse. Worksheet Template`](#whse-worksheet-template) | Name ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |

## Whse. Worksheet Line

Depo çalışma sayfası satırları

> Tablo numarası 7326. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Worksheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Worksheet Line]`.

**Birincil anahtar:** `Worksheet Template Name`, `Name`, `Location Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Source Type` | Integer |  | Kaynak türü | 4 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 5 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Subline No.` | Integer |  | Kaynak alt satır numarası | 8 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 10 |
| `Shelf No.` | Code | 10 | Raf numarası | 11 |
| `From Zone Code` | Code | 10 | Çıkış bölgesi kodu | 12 |
| `From Bin Code` | Code | 20 | Çıkış rafı kodu | 13 |
| `To Bin Code` | Code | 20 | Varış rafı kodu | 14 |
| `To Zone Code` | Code | 10 | Varış bölgesi kodu | 15 |
| `Item No.` | Code | 20 | Stok numarası | 16 |
| `Quantity` | Decimal |  | Miktar | 17 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 18 |
| `Qty. Outstanding` | Decimal |  | Bekleyen miktar | 19 |
| `Qty. Outstanding (Base)` | Decimal |  | Bekleyen miktar (temel birimde) | 20 |
| `Qty. to Handle` | Decimal |  | İşlenecek miktar | 21 |
| `Qty. to Handle (Base)` | Decimal |  | İşlenecek miktar (temel birimde) | 22 |
| `Qty. Handled` | Decimal |  | İşlenen miktar | 23 |
| `Qty. Handled (Base)` | Decimal |  | İşlenen miktar (temel birimde) | 24 |
| `From Unit of Measure Code` | Code | 10 | Çıkış ölçü birimi kodu | 27 |
| `Qty. per From Unit of Measure` | Decimal |  | Çıkış ölçü birimindeki temel miktar | 28 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 29 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 30 |
| `Variant Code` | Code | 10 | Varyant kodu | 31 |
| `Description` | Text | 100 | Açıklama | 32 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 33 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 35 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 39 |
| `Destination No.` | Code | 20 | Varış numarası | 40 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 41 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 42 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 43 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 44 |
| `Shipment Date` | Date |  | Sevk tarihi | 45 |
| `Whse. Document Type` | Enum |  | Depo belgesi türü (0 boş, 1 Mal girişi, 2 Sevkiyat, 3 Depo içi yerleştirme, 4 Depo içi toplama, 5 Üretim, 6 Depo taşıma çalışma sayfası, 7 Depo içi taşıma, 8 Montaj, 9 Proje) | 46 |
| `Whse. Document No.` | Code | 20 | Depo belgesi numarası | 47 |
| `Whse. Document Line No.` | Integer |  | Depo belgesi satır numarası | 48 |
| `Qty. Rounding Precision` | Decimal |  | Miktar yuvarlama hassasiyeti | 50 |
| `Qty. Rounding Precision (Base)` | Decimal |  | Miktar yuvarlama hassasiyeti (temel birimde) | 51 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Whse. Worksheet Template`](#whse-worksheet-template) | Name ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `From Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `To Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Code = To Bin Code; To Zone Code = '' iken |
| `To Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `From Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Whse. Document No.` | [`Posted Whse. Receipt Header`](#posted-whse-receipt-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Receipt iken |
| `Whse. Document No.` | [`Warehouse Shipment Header`](#warehouse-shipment-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Shipment iken |
| `Whse. Document No.` | [`Whse. Internal Put-away Header`](#whse-internal-put-away-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Internal Put-away iken |
| `Whse. Document No.` | [`Whse. Internal Pick Header`](#whse-internal-pick-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Internal Pick iken |
| `Whse. Document No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Job iken |
| `Whse. Document No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Assembly iken |
| `Whse. Document No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; No. = Whse. Document No.; Whse. Document Type = Production iken |
| `Whse. Document Line No.` | [`Posted Whse. Receipt Line`](#posted-whse-receipt-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Receipt iken |
| `Whse. Document Line No.` | [`Warehouse Shipment Line`](#warehouse-shipment-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Shipment iken |
| `Whse. Document Line No.` | [`Whse. Internal Put-away Line`](#whse-internal-put-away-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Internal Put-away iken |
| `Whse. Document Line No.` | [`Whse. Internal Pick Line`](#whse-internal-pick-line) | Line No. ile eşleşir; No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Internal Pick iken |
| `Whse. Document Line No.` | [`Job Planning Line`](12-proje-kaynak.md#job-planning-line) | Job Contract Entry No. ile eşleşir; Job No. = Whse. Document No.; Job Contract Entry No. = Whse. Document Line No.; Whse. Document Type = Job iken |
| `Whse. Document Line No.` | [`Assembly Line`](10-uretim.md#assembly-line) | Line No. ile eşleşir; Document No. = Whse. Document No.; Line No. = Whse. Document Line No.; Whse. Document Type = Assembly iken |
| `Whse. Document Line No.` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Whse. Document No.; Line No. = Line No.; Whse. Document Type = Production iken |

## Whse. Internal Pick Header

Depo içi toplama başlıkları

> Tablo numarası 7333. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Internal Pick Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Internal Pick Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 2 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 3 |
| `Assignment Date` | Date |  | Atama tarihi | 4 |
| `Assignment Time` | Time |  | Atama saati | 5 |
| `Sorting Method` | Enum |  | Sıralama yöntemi (0 Yok, 1 Stok, 2 Raf, 3 Vade tarihi) | 6 |
| `No. Series` | Code | 20 | Numara serisi | 7 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 11 |
| `To Bin Code` | Code | 20 | Varış rafı kodu | 12 |
| `To Zone Code` | Code | 10 | Varış bölgesi kodu | 13 |
| `Document Status` | Option |  | Belge durumu (0 boş, 1 Kısmen toplandı, 2 Tamamen toplandı) | 34 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `Status` | Option |  | Durum (0 Açık, 1 Serbest bırakıldı) | 47 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `To Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; To Zone Code = '' iken |
| `To Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |

## Whse. Internal Pick Line

Depo içi toplama satırları

> Tablo numarası 7334. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Internal Pick Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Internal Pick Line]`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 10 |
| `Shelf No.` | Code | 10 | Raf numarası | 11 |
| `To Bin Code` | Code | 20 | Varış rafı kodu | 12 |
| `To Zone Code` | Code | 10 | Varış bölgesi kodu | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 16 |
| `Qty. Outstanding` | Decimal |  | Bekleyen miktar | 19 |
| `Qty. Outstanding (Base)` | Decimal |  | Bekleyen miktar (temel birimde) | 20 |
| `Qty. Picked` | Decimal |  | Toplanan miktar | 23 |
| `Qty. Picked (Base)` | Decimal |  | Toplanan miktar (temel birimde) | 24 |
| `Pick Qty.` | Decimal |  | Toplama miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 27 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 28 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 29 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 30 |
| `Variant Code` | Code | 10 | Varyant kodu | 31 |
| `Description` | Text | 100 | Açıklama | 32 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 33 |
| `Status` | Option |  | Durum (0 boş, 1 Kısmen toplandı, 2 Tamamen toplandı) | 34 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 35 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `Cubage` | Decimal |  | Hacim | 37 |
| `Weight` | Decimal |  | Ağırlık | 38 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `To Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; To Zone Code = '' iken |
| `To Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Whse. Internal Put-away Header

Depo içi yerleştirme başlıkları

> Tablo numarası 7331. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Internal Put-away Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Internal Put-away Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 2 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 3 |
| `Assignment Date` | Date |  | Atama tarihi | 4 |
| `Assignment Time` | Time |  | Atama saati | 5 |
| `No. Series` | Code | 20 | Numara serisi | 6 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 7 |
| `From Bin Code` | Code | 20 | Çıkış rafı kodu | 8 |
| `From Zone Code` | Code | 10 | Çıkış bölgesi kodu | 9 |
| `Due Date` | Date |  | Vade tarihi | 10 |
| `Document Status` | Option |  | Belge durumu (0 boş, 1 Kısmen yerleştirildi, 2 Tamamen yerleştirildi) | 11 |
| `Sorting Method` | Enum |  | Sıralama yöntemi (0 Yok, 1 Stok, 2 Raf, 3 Vade tarihi) | 12 |
| `Status` | Option |  | Durum (0 Açık, 1 Serbest bırakıldı) | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `From Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; From Zone Code = '' iken |
| `From Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |

## Whse. Internal Put-away Line

Depo içi yerleştirme satırları

> Tablo numarası 7332. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Internal Put-away Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Internal Put-away Line]`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 10 |
| `Shelf No.` | Code | 10 | Raf numarası | 11 |
| `From Bin Code` | Code | 20 | Çıkış rafı kodu | 12 |
| `From Zone Code` | Code | 10 | Çıkış bölgesi kodu | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 16 |
| `Qty. Outstanding` | Decimal |  | Bekleyen miktar | 19 |
| `Qty. Outstanding (Base)` | Decimal |  | Bekleyen miktar (temel birimde) | 20 |
| `Qty. Put Away` | Decimal |  | Yerleştirilen miktar | 23 |
| `Qty. Put Away (Base)` | Decimal |  | Yerleştirilen miktar (temel birimde) | 24 |
| `Put-away Qty.` | Decimal |  | Yerleştirme miktarı; FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 25 |
| `Put-away Qty. (Base)` | Decimal |  | Yerleştirme miktarı (temel birimde); FlowField, SQL'de yok, kaynağı Warehouse Activity Line | 26 |
| `Status` | Option |  | Durum (0 boş, 1 Kısmen yerleştirildi, 2 Tamamen yerleştirildi) | 27 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 29 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 30 |
| `Variant Code` | Code | 10 | Varyant kodu | 31 |
| `Description` | Text | 100 | Açıklama | 32 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 33 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 35 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `Cubage` | Decimal |  | Hacim | 37 |
| `Weight` | Decimal |  | Ağırlık | 38 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Internal Movement Header

Depo içi taşıma başlıkları

> Tablo numarası 7346. SQL adı: Business Central'da `[ŞİRKET ADI$Internal Movement Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Internal Movement Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 2 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 3 |
| `Assignment Date` | Date |  | Atama tarihi | 4 |
| `Assignment Time` | Time |  | Atama saati | 5 |
| `No. Series` | Code | 20 | Numara serisi | 6 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 7 |
| `To Bin Code` | Code | 20 | Varış rafı kodu | 8 |
| `Due Date` | Date |  | Vade tarihi | 10 |
| `Sorting Method` | Enum |  | Sıralama yöntemi (0 Yok, 1 Stok, 2 Raf, 3 Vade tarihi) | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `To Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code |

## Internal Movement Line

Depo içi taşıma satırları

> Tablo numarası 7347. SQL adı: Business Central'da `[ŞİRKET ADI$Internal Movement Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Internal Movement Line]`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 10 |
| `Shelf No.` | Code | 10 | Raf numarası | 11 |
| `From Bin Code` | Code | 20 | Çıkış rafı kodu | 12 |
| `To Bin Code` | Code | 20 | Varış rafı kodu | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Quantity` | Decimal |  | Miktar | 15 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 16 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 29 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 30 |
| `Variant Code` | Code | 10 | Varyant kodu | 31 |
| `Description` | Text | 100 | Açıklama | 32 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 33 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 35 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `Cubage` | Decimal |  | Hacim | 37 |
| `Weight` | Decimal |  | Ağırlık | 38 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `From Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code |
| `To Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |

## Posted Invt. Pick Header

Kaydedilmiş stok toplama başlıkları

> Tablo numarası 7342. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Invt_ Pick Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Invt_ Pick Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 4 |
| `Assignment Date` | Date |  | Atama tarihi | 5 |
| `Assignment Time` | Time |  | Atama saati | 6 |
| `Registering Date` | Date |  | Depo kayıt tarihi | 8 |
| `No. Series` | Code | 20 | Numara serisi | 9 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 10 |
| `Invt Pick No.` | Code | 20 | Stok toplama numarası | 11 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 12 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Bin Mandatory` | Boolean |  | Raf (bin) zorunlu; FlowField, SQL'de yok, kaynağı Location | 21 |
| `Source No.` | Code | 20 | Kaynak numarası | 7306 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 7307 |
| `Source Type` | Integer |  | Kaynak türü | 7308 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 7309 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 7310 |
| `Destination No.` | Code | 20 | Varış numarası | 7311 |
| `External Document No.` | Code | 35 | Dış belge numarası | 7312 |
| `Shipment Date` | Date |  | Sevk tarihi | 7314 |
| `External Document No.2` | Code | 35 | İkinci dış belge numarası | 7315 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source No.` | [`Purch. Rcpt. Header`](06-satinalma.md#purch-rcpt-header) | No. ile eşleşir; No. = Source No.; Source Type = 120 iken |
| `Source No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | No. ile eşleşir; No. = Source No.; Source Type = 110 iken |
| `Source No.` | [`Return Shipment Header`](06-satinalma.md#return-shipment-header) | No. ile eşleşir; No. = Source No.; Source Type = 6650 iken |
| `Source No.` | [`Return Receipt Header`](05-satis.md#return-receipt-header) | No. ile eşleşir; No. = Source No.; Source Type = 6660 iken |
| `Source No.` | [`Transfer Shipment Header`](08-stok.md#transfer-shipment-header) | No. ile eşleşir; No. = Source No.; Source Type = 5744 iken |
| `Source No.` | [`Transfer Receipt Header`](08-stok.md#transfer-receipt-header) | No. ile eşleşir; No. = Source No.; Source Type = 5746 iken |
| `Source No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; No. = Source No.; Source Type = 5405 iken |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |

## Posted Invt. Pick Line

Kaydedilmiş stok toplama satırları

> Tablo numarası 7343. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Invt_ Pick Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Invt_ Pick Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Source Type` | Integer |  | Kaynak türü | 4 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 5 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Subline No.` | Integer |  | Kaynak alt satır numarası | 8 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 11 |
| `Shelf No.` | Code | 10 | Raf numarası | 12 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Variant Code` | Code | 10 | Varyant kodu | 15 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 16 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 17 |
| `Description` | Text | 100 | Açıklama | 18 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 19 |
| `Quantity` | Decimal |  | Miktar | 20 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 21 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 31 |
| `Due Date` | Date |  | Vade tarihi | 34 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 39 |
| `Destination No.` | Code | 20 | Varış numarası | 40 |
| `Whse. Activity No.` | Code | 20 | Depo faaliyeti numarası | 41 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 42 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 43 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 44 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6503 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 7300 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 7301 |
| `Action Type` | Enum |  | İşlem türü (0 boş, 1 Al, 2 Koy) | 7305 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 7312 |
| `Subc. Purchase Line Type` | Enum |  | Satınalma satırının fason türü; Subcontracting eklentisi | 20549 |
| `Subc. Transfer WIP Item` | Boolean |  | Yarı mamulü fasoncuya gönder; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = Zone Code; Action Type ≠ Take iken |
| `Bin Code` | [`Bin Content`](#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Zone Code = Zone Code; Action Type = Take iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Code ile eşleşir |

## Posted Invt. Put-away Header

Kaydedilmiş stok yerleştirme başlıkları

> Tablo numarası 7340. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Invt_ Put-away Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Invt_ Put-away Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 4 |
| `Assignment Date` | Date |  | Atama tarihi | 5 |
| `Assignment Time` | Time |  | Atama saati | 6 |
| `Registering Date` | Date |  | Depo kayıt tarihi | 8 |
| `No. Series` | Code | 20 | Numara serisi | 9 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 10 |
| `Invt. Put-away No.` | Code | 20 | Stok yerleştirme numarası | 11 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 12 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Bin Mandatory` | Boolean |  | Raf (bin) zorunlu; FlowField, SQL'de yok, kaynağı Location | 21 |
| `Source No.` | Code | 20 | Kaynak numarası | 7306 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 7307 |
| `Source Type` | Integer |  | Kaynak türü | 7308 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 7309 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 7310 |
| `Destination No.` | Code | 20 | Varış numarası | 7311 |
| `External Document No.` | Code | 35 | Dış belge numarası | 7312 |
| `Expected Receipt Date` | Date |  | Beklenen teslim alma tarihi | 7313 |
| `External Document No.2` | Code | 35 | İkinci dış belge numarası | 7315 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source No.` | [`Purch. Rcpt. Header`](06-satinalma.md#purch-rcpt-header) | No. ile eşleşir; No. = Source No.; Source Type = 120 iken |
| `Source No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | No. ile eşleşir; No. = Source No.; Source Type = 110 iken |
| `Source No.` | [`Return Shipment Header`](06-satinalma.md#return-shipment-header) | No. ile eşleşir; No. = Source No.; Source Type = 6650 iken |
| `Source No.` | [`Return Receipt Header`](05-satis.md#return-receipt-header) | No. ile eşleşir; No. = Source No.; Source Type = 6660 iken |
| `Source No.` | [`Transfer Shipment Header`](08-stok.md#transfer-shipment-header) | No. ile eşleşir; No. = Source No.; Source Type = 5744 iken |
| `Source No.` | [`Transfer Receipt Header`](08-stok.md#transfer-receipt-header) | No. ile eşleşir; No. = Source No.; Source Type = 5746 iken |
| `Source No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; No. = Source No.; Source Type = 5405 iken |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |

## Posted Invt. Put-away Line

Kaydedilmiş stok yerleştirme satırları

> Tablo numarası 7341. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Invt_ Put-away Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Invt_ Put-away Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Source Type` | Integer |  | Kaynak türü | 4 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 5 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Subline No.` | Integer |  | Kaynak alt satır numarası | 8 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 11 |
| `Shelf No.` | Code | 10 | Raf numarası | 12 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Variant Code` | Code | 10 | Varyant kodu | 15 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 16 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 17 |
| `Description` | Text | 100 | Açıklama | 18 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 19 |
| `Quantity` | Decimal |  | Miktar | 20 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 21 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 31 |
| `Due Date` | Date |  | Vade tarihi | 34 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 39 |
| `Destination No.` | Code | 20 | Varış numarası | 40 |
| `Whse. Activity No.` | Code | 20 | Depo faaliyeti numarası | 41 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 42 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 43 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 44 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6503 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 7300 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 7301 |
| `Action Type` | Enum |  | İşlem türü (0 boş, 1 Al, 2 Koy) | 7305 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 7312 |
| `Subc. Purchase Line Type` | Enum |  | Satınalma satırının fason türü; Subcontracting eklentisi | 20549 |
| `Transfer WIP Item` | Boolean |  | Yarı mamul transferi; Subcontracting eklentisi | 20560 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = Zone Code; Action Type ≠ Take iken |
| `Bin Code` | [`Bin Content`](#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Zone Code = Zone Code; Action Type = Take iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Code ile eşleşir |

## Registered Invt. Movement Hdr.

Kaydedilmiş stok taşıma başlıkları

> Tablo numarası 7344. SQL adı: Business Central'da `[ŞİRKET ADI$Registered Invt_ Movement Hdr_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Registered Invt_ Movement Hdr_]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 2 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 3 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 4 |
| `Assignment Date` | Date |  | Atama tarihi | 5 |
| `Assignment Time` | Time |  | Atama saati | 6 |
| `Registering Date` | Date |  | Depo kayıt tarihi | 8 |
| `No. Series` | Code | 20 | Numara serisi | 9 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Warehouse Comment Line | 10 |
| `Invt. Movement No.` | Code | 20 | Stok taşıma numarası | 11 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 12 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 20 |
| `Source No.` | Code | 20 | Kaynak numarası | 7306 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 7307 |
| `Source Type` | Integer |  | Kaynak türü | 7308 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 7309 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 7310 |
| `Destination No.` | Code | 20 | Varış numarası | 7311 |
| `External Document No.` | Code | 35 | Dış belge numarası | 7312 |
| `Shipment Date` | Date |  | Sevk tarihi | 7314 |
| `External Document No.2` | Code | 35 | İkinci dış belge numarası | 7315 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Assigned User ID` | [`Warehouse Employee`](#warehouse-employee) | anahtarla eşleşir; Location Code = Location Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source No.` | [`Purch. Rcpt. Header`](06-satinalma.md#purch-rcpt-header) | No. ile eşleşir; No. = Source No.; Source Type = 120 iken |
| `Source No.` | [`Sales Shipment Header`](05-satis.md#sales-shipment-header) | No. ile eşleşir; No. = Source No.; Source Type = 110 iken |
| `Source No.` | [`Return Shipment Header`](06-satinalma.md#return-shipment-header) | No. ile eşleşir; No. = Source No.; Source Type = 6650 iken |
| `Source No.` | [`Return Receipt Header`](05-satis.md#return-receipt-header) | No. ile eşleşir; No. = Source No.; Source Type = 6660 iken |
| `Source No.` | [`Transfer Shipment Header`](08-stok.md#transfer-shipment-header) | No. ile eşleşir; No. = Source No.; Source Type = 5744 iken |
| `Source No.` | [`Transfer Receipt Header`](08-stok.md#transfer-receipt-header) | No. ile eşleşir; No. = Source No.; Source Type = 5746 iken |
| `Source No.` | [`Assembly Header`](10-uretim.md#assembly-header) | No. ile eşleşir; No. = Source No.; Source Type = 900 iken |
| `Source No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir; No. = Source No.; Source Type = 5405 iken |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |

## Registered Invt. Movement Line

Kaydedilmiş stok taşıma satırları

> Tablo numarası 7345. SQL adı: Business Central'da `[ŞİRKET ADI$Registered Invt_ Movement Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Registered Invt_ Movement Line]`.

**Birincil anahtar:** `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Source Type` | Integer |  | Kaynak türü | 4 |
| `Source Subtype` | Option |  | Kaynak alt türü (belge türü) | 5 |
| `Source No.` | Code | 20 | Kaynak numarası | 6 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 7 |
| `Source Subline No.` | Integer |  | Kaynak alt satır numarası | 8 |
| `Source Document` | Enum |  | Kaynak belge (0 boş, 1 Satış siparişi, 4 Satış iade siparişi, 5 Satınalma siparişi, 8 Satınalma iade siparişi, 9 Giriş transferi, 10 Çıkış transferi, 11 Üretim sarfı, 12 Üretim çıktısı, 18 Servis siparişi, 20 Montaj sarfı, 21 Montaj emri, 22 Proje kullanımı) | 9 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 11 |
| `Shelf No.` | Code | 10 | Raf numarası | 12 |
| `Sorting Sequence No.` | Integer |  | Sıralama numarası | 13 |
| `Item No.` | Code | 20 | Stok numarası | 14 |
| `Variant Code` | Code | 10 | Varyant kodu | 15 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 16 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 17 |
| `Description` | Text | 100 | Açıklama | 18 |
| `Description 2` | Text | 50 | Açıklamanın devamı | 19 |
| `Quantity` | Decimal |  | Miktar | 20 |
| `Qty. (Base)` | Decimal |  | Miktar (temel birimde) | 21 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 31 |
| `Due Date` | Date |  | Vade tarihi | 34 |
| `Destination Type` | Enum |  | Varış türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Lokasyon, 4 Stok, 5 Üretim ailesi, 6 Satış siparişi) | 39 |
| `Destination No.` | Code | 20 | Varış numarası | 40 |
| `Whse. Activity No.` | Code | 20 | Depo faaliyeti numarası | 41 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 42 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 43 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 44 |
| `Serial No.` | Code | 50 | Seri numarası | 6500 |
| `Lot No.` | Code | 50 | Lot numarası | 6501 |
| `Warranty Date` | Date |  | Garanti bitiş tarihi | 6502 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 6503 |
| `Package No.` | Code | 50 | Paket numarası | 6515 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 7300 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 7301 |
| `Action Type` | Enum |  | İşlem türü (0 boş, 1 Al, 2 Koy) | 7305 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 7312 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Destination No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Destination Type = Vendor iken |
| `Destination No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Destination Type = Customer iken |
| `Destination No.` | [`Location`](08-stok.md#location) | Code ile eşleşir; Destination Type = Location iken |
| `Destination No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Destination Type = Item iken |
| `Destination No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Destination Type = Sales Order iken |
| `Destination No.` | [`Family`](10-uretim.md#family) | No. ile eşleşir; Destination Type = Family iken |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code; Zone Code = Zone Code; Action Type ≠ Take iken |
| `Bin Code` | [`Bin Content`](#bin-content) | Bin Code ile eşleşir; Location Code = Location Code; Action Type = Take iken |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Code ile eşleşir |

## Put-away Template Header

Yerleştirme şablonları

> Tablo numarası 7307. SQL adı: Business Central'da `[ŞİRKET ADI$Put-away Template Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Put-away Template Header]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Put-away Template Line

Yerleştirme şablonunun raf arama kuralları

> Tablo numarası 7308. SQL adı: Business Central'da `[ŞİRKET ADI$Put-away Template Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Put-away Template Line]`.

**Birincil anahtar:** `Put-away Template Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Put-away Template Code` | Code | 10 | Yerleştirme şablonu kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Find Fixed Bin` | Boolean |  | Sabit raf ara | 4 |
| `Find Floating Bin` | Boolean |  | Değişken raf ara | 5 |
| `Find Same Item` | Boolean |  | Aynı stokun olduğu rafı ara | 6 |
| `Find Unit of Measure Match` | Boolean |  | Aynı ölçü birimli rafı ara | 7 |
| `Find Bin w. Less than Min. Qty` | Boolean |  | En az miktarın altındaki rafı ara | 8 |
| `Find Empty Bin` | Boolean |  | Boş raf ara | 9 |

## Item Identifier

El terminalinde okutulan stok tanımlayıcıları

> Tablo numarası 7704. SQL adı: Business Central'da `[ŞİRKET ADI$Item Identifier$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Item Identifier]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Item No.` | Code | 20 | Stok numarası | 2 |
| `Variant Code` | Code | 10 | Varyant kodu | 3 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |

## Whse. Cross-Dock Opportunity

Çapraz sevkiyat olanakları: gelen malın doğrudan sevk edileceği belgeler

> Tablo numarası 5768. SQL adı: Business Central'da `[ŞİRKET ADI$Whse_ Cross-Dock Opportunity$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Whse_ Cross-Dock Opportunity]`.

**Birincil anahtar:** `Source Template Name`, `Source Name/No.`, `Source Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Source Template Name` | Code | 10 | Kaynak çalışma sayfası şablonu | 1 |
| `Source Name/No.` | Code | 20 | Kaynak adı veya numarası | 2 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `From Source Type` | Integer |  | Gelen malın kaynak türü (tablo numarası) | 5 |
| `From Source Subtype` | Option |  | Gelen malın kaynak alt türü | 6 |
| `From Source No.` | Code | 20 | Gelen malın belge numarası | 7 |
| `From Source Line No.` | Integer |  | Gelen malın belge satır numarası | 8 |
| `From Source Subline No.` | Integer |  | Gelen malın alt satır numarası | 9 |
| `From Source Document` | Option |  | Gelen malın kaynak belgesi | 10 |
| `To Source Type` | Integer |  | İhtiyacın kaynak türü (tablo numarası) | 11 |
| `To Source Subtype` | Option |  | İhtiyacın kaynak alt türü | 12 |
| `To Source No.` | Code | 20 | İhtiyacın belge numarası | 13 |
| `To Source Line No.` | Integer |  | İhtiyacın belge satır numarası | 14 |
| `To Source Subline No.` | Integer |  | İhtiyacın alt satır numarası | 15 |
| `To Source Document` | Option |  | İhtiyacın kaynak belgesi | 16 |
| `Item No.` | Code | 20 | Stok numarası | 17 |
| `Variant Code` | Code | 10 | Varyant kodu | 18 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 19 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 20 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 21 |
| `Qty. Needed` | Decimal |  | Gereken miktar | 24 |
| `Qty. Needed (Base)` | Decimal |  | Gereken miktar (temel birimde) | 25 |
| `Qty. to Cross-Dock` | Decimal |  | Çapraz sevk edilecek miktar | 26 |
| `Qty. to Cross-Dock (Base)` | Decimal |  | Çapraz sevk edilecek miktar (temel birimde) | 27 |
| `Qty. Cross-Docked (Base)` | Decimal |  | Çapraz sevk edilen miktar (temel birimde); FlowField, SQL'de yok, kaynağı Whse. Cross-Dock Opportunity | 28 |
| `Total Qty. Needed (Base)` | Decimal |  | Toplam gereken miktar (temel birimde); FlowField, SQL'de yok, kaynağı Whse. Cross-Dock Opportunity | 29 |
| `Reserved Quantity` | Decimal |  | Rezerve miktar; FlowField, SQL'de yok, kaynağı Reservation Entry | 36 |
| `Reserved Qty. (Base)` | Decimal |  | Rezerve miktar (temel birimde); FlowField, SQL'de yok, kaynağı Reservation Entry | 37 |
| `To-Src. Unit of Measure Code` | Code | 10 | İhtiyacın ölçü birimi kodu | 39 |
| `To-Src. Qty. per Unit of Meas.` | Decimal |  | İhtiyacın ölçü birimindeki temel miktar | 40 |
| `Due Date` | Date |  | Vade tarihi | 41 |
| `Pick Qty.` | Decimal |  | Toplama miktarı | 42 |
| `Pick Qty. (Base)` | Decimal |  | Toplama miktarı (temel birimde) | 43 |
| `Picked Qty.` | Decimal |  | Toplanan miktar | 44 |
| `Picked Qty. (Base)` | Decimal |  | Toplanan miktar (temel birimde) | 45 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `To-Src. Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |

## Warehouse Comment Line

Depo belgelerinin yorumları

> Tablo numarası 5770. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Comment Line]`.

**Birincil anahtar:** `Table Name`, `Type`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Option |  | Tablo adı (0 Depo faaliyeti, 1 Depo girişi, 2 Depo sevkiyatı, 3 Depo içi yerleştirme, 4 Depo içi toplama, 5 Kaydedilmiş depo faaliyeti, 6 Kaydedilmiş depo girişi, 7 Kaydedilmiş depo sevkiyatı, 8 Kaydedilmiş stok yerleştirme, 9 Kaydedilmiş stok toplama, 10 Kaydedilmiş stok taşıma, 11 Depo içi taşıma) | 1 |
| `Type` | Enum |  | Tür (0 boş, 1 Yerleştirme, 2 Toplama, 3 Taşıma, 4 Stok yerleştirme, 5 Stok toplama, 6 Stok taşıma) | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Date` | Date |  | Tarih | 5 |
| `Code` | Code | 10 | Kod | 6 |
| `Comment` | Text | 80 | Yorum | 7 |

## Warehouse Source Filter

Depo belgesine kaynak seçen kayıtlı süzgeçler

> Tablo numarası 5771. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Source Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Source Filter]`.

**Birincil anahtar:** `Type`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Item No. Filter` | Code | 100 | Stok numarası süzgeci | 3 |
| `Variant Code Filter` | Code | 100 | Varyant kodu süzgeci | 4 |
| `Unit of Measure Filter` | Code | 100 | Ölçü birimi süzgeci | 5 |
| `Sell-to Customer No. Filter` | Code | 100 | Sipariş müşterisi: müşteri numarası süzgeci | 6 |
| `Buy-from Vendor No. Filter` | Code | 100 | Sipariş verilen satıcı: satıcı numarası süzgeci | 7 |
| `Customer No. Filter` | Code | 100 | Müşteri numarası süzgeci | 8 |
| `Planned Delivery Date Filter` | Date |  | Planlanan teslim tarihi süzgeci; FlowFilter, SQL'de yok | 10 |
| `Shipment Method Code Filter` | Code | 100 | Teslim şekli kodu süzgeci | 11 |
| `Shipping Agent Code Filter` | Code | 100 | Nakliyeci kodu süzgeci | 12 |
| `Shipping Advice Filter` | Code | 100 | Sevk şekli (kısmi veya tam) süzgeci | 13 |
| `Do Not Fill Qty. to Handle` | Boolean |  | İşlenecek miktarı doldurma | 15 |
| `Show Filter Request` | Boolean |  | Süzgeç penceresini göster | 16 |
| `Shipping Agent Service Filter` | Code | 100 | Nakliyeci hizmeti süzgeci | 17 |
| `In-Transit Code Filter` | Code | 100 | Yoldaki stok lokasyonu kodu süzgeci | 18 |
| `Transfer-from Code Filter` | Code | 100 | Çıkış lokasyonu: kod süzgeci | 19 |
| `Transfer-to Code Filter` | Code | 100 | Varış lokasyonu: kod süzgeci | 20 |
| `Planned Shipment Date Filter` | Date |  | Planlanan sevk tarihi süzgeci; FlowFilter, SQL'de yok | 21 |
| `Planned Receipt Date Filter` | Date |  | Planlanan teslim alma tarihi süzgeci; FlowFilter, SQL'de yok | 22 |
| `Expected Receipt Date Filter` | Date |  | Beklenen teslim alma tarihi süzgeci; FlowFilter, SQL'de yok | 23 |
| `Shipment Date Filter` | Date |  | Sevk tarihi süzgeci; FlowFilter, SQL'de yok | 24 |
| `Receipt Date Filter` | Date |  | Teslim alma tarihi süzgeci; FlowFilter, SQL'de yok | 25 |
| `Sales Shipment Date Filter` | Date |  | Satış sevk tarihi süzgeci; FlowFilter, SQL'de yok | 28 |
| `Job No.` | Code | 20 | Proje numarası | 45 |
| `Reserved From Stock` | Enum |  | Stoktan rezerve olma koşulu (0 boş, 1 Yok, 2 Kısmi, 3 Tam ve kısmi, 4 Tam) | 96 |
| `Source No. Filter` | Code | 100 | Kaynak numarası süzgeci | 98 |
| `Source Document` | Code | 250 | Kaynak belge | 99 |
| `Type` | Option |  | Tür (0 Giriş, 1 Çıkış) | 100 |
| `Sales Orders` | Boolean |  | Satış siparişlerini al | 101 |
| `Sales Return Orders` | Boolean |  | Satış iade siparişlerini al | 102 |
| `Purchase Orders` | Boolean |  | Satınalma siparişlerini al | 103 |
| `Purchase Return Orders` | Boolean |  | Satınalma iade siparişlerini al | 104 |
| `Inbound Transfers` | Boolean |  | Giriş transferlerini al | 105 |
| `Outbound Transfers` | Boolean |  | Çıkış transferlerini al | 106 |
| `Partial` | Boolean |  | Kısmi sevkiyatı kabul eden belgeler | 108 |
| `Complete` | Boolean |  | Tam sevkiyat isteyen belgeler | 109 |
| `Job Task No. Filter` | Code | 100 | Proje görevi numarası süzgeci | 1001 |
| `Planned Delivery Date` | Text | 250 | Planlanan teslim tarihi süzgeci | 7300 |
| `Planned Shipment Date` | Text | 250 | Planlanan sevk tarihi süzgeci | 7301 |
| `Planned Receipt Date` | Text | 250 | Planlanan teslim alma tarihi süzgeci | 7302 |
| `Expected Receipt Date` | Text | 250 | Beklenen teslim alma tarihi süzgeci | 7303 |
| `Shipment Date` | Text | 250 | Sevk tarihi süzgeci | 7304 |
| `Receipt Date` | Text | 250 | Teslim alma tarihi süzgeci | 7305 |
| `Sales Shipment Date` | Text | 250 | Satış sevk tarihi | 7306 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5401 |
| `Prod. Order Line No. Filter` | Text | 100 | Üretim emri satır numarası süzgeci | 99000754 |
| `Service Orders` | Boolean |  | Servis siparişlerini al | 110 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Item No. Filter` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Variant Code Filter` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir |
| `Unit of Measure Filter` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Sell-to Customer No. Filter` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Buy-from Vendor No. Filter` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Customer No. Filter` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Shipment Method Code Filter` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Shipping Agent Code Filter` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Shipping Agent Service Filter` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir |
| `In-Transit Code Filter` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Transfer-from Code Filter` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Transfer-to Code Filter` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Job Task No. Filter` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Prod. Order No.` | [`Production Order`](10-uretim.md#production-order) | No. ile eşleşir |
| `Prod. Order Line No. Filter` | [`Prod. Order Line`](10-uretim.md#prod-order-line) | Line No. ile eşleşir; Prod. Order No. = Prod. Order No. |

## Warehouse Reason Code

Depo neden kodları

> Tablo numarası 7389. SQL adı: Business Central'da `[ŞİRKET ADI$Warehouse Reason Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Warehouse Reason Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Bin Creation Wksh. Template

Raf oluşturma sayfası şablonları

> Tablo numarası 7336. SQL adı: Business Central'da `[ŞİRKET ADI$Bin Creation Wksh_ Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bin Creation Wksh_ Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `Type` | Option |  | Tür (0 Raf, 1 Raf içeriği) | 9 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 16 |

## Bin Creation Wksh. Name

Raf oluşturma sayfası adları

> Tablo numarası 7337. SQL adı: Business Central'da `[ŞİRKET ADI$Bin Creation Wksh_ Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bin Creation Wksh_ Name]`.

**Birincil anahtar:** `Worksheet Template Name`, `Name`, `Location Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 7 |
| `Template Type` | Option |  | Şablon türü (0 Yerleştirme, 1 Toplama, 2 Taşıma); FlowField, SQL'de yok, kaynağı Bin Creation Wksh. Template | 21 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Bin Creation Worksheet Line | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Bin Creation Wksh. Template`](#bin-creation-wksh-template) | Name ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |

## Bin Creation Worksheet Line

Toplu raf oluşturma satırları

> Tablo numarası 7338. SQL adı: Business Central'da `[ŞİRKET ADI$Bin Creation Worksheet Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bin Creation Worksheet Line]`.

**Birincil anahtar:** `Worksheet Template Name`, `Name`, `Location Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Worksheet Template Name` | Code | 10 | Çalışma sayfası şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Type` | Option |  | Tür (0 Raf, 1 Raf içeriği) | 4 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 5 |
| `Zone Code` | Code | 10 | Bölge (zone) kodu | 6 |
| `Bin Code` | Code | 20 | Raf (bin) kodu | 7 |
| `Item No.` | Code | 20 | Stok numarası | 8 |
| `Description` | Text | 100 | Açıklama | 9 |
| `Bin Type Code` | Code | 10 | Raf türü kodu | 10 |
| `Warehouse Class Code` | Code | 10 | Depo sınıfı kodu | 11 |
| `Block Movement` | Option |  | Hareket engeli (0 boş, 1 Giriş, 2 Çıkış, 3 Hepsi) | 12 |
| `Min. Qty.` | Decimal |  | En az miktar | 15 |
| `Max. Qty.` | Decimal |  | En çok miktar | 16 |
| `Special Equipment Code` | Code | 10 | Özel ekipman kodu | 20 |
| `Bin Ranking` | Integer |  | Raf sıralaması | 21 |
| `Maximum Cubage` | Decimal |  | En çok hacim | 22 |
| `Maximum Weight` | Decimal |  | En çok ağırlık | 23 |
| `Fixed` | Boolean |  | Sabit raf | 37 |
| `Default` | Boolean |  | Varsayılan | 38 |
| `Cross-Dock Bin` | Boolean |  | Çapraz sevkiyat rafı | 40 |
| `User ID` | Code | 50 | Kullanıcı | 67 |
| `Variant Code` | Code | 10 | Varyant kodu | 5402 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 5404 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 5407 |
| `Dedicated` | Boolean |  | Özel amaca ayrılmış | 5408 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Worksheet Template Name` | [`Bin Creation Wksh. Template`](#bin-creation-wksh-template) | Name ile eşleşir; Type = Type |
| `Name` | [`Bin Creation Wksh. Name`](#bin-creation-wksh-name) | Name ile eşleşir; Worksheet Template Name = Worksheet Template Name |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Zone Code` | [`Zone`](#zone) | Code ile eşleşir; Location Code = Location Code |
| `Bin Code` | [`Bin`](#bin) | Code ile eşleşir; Location Code = Location Code |
| `Item No.` | [`Item`](08-stok.md#item) | No. ile eşleşir |
| `Bin Type Code` | [`Bin Type`](#bin-type) | Code ile eşleşir |
| `Warehouse Class Code` | [`Warehouse Class`](#warehouse-class) | Code ile eşleşir |
| `Special Equipment Code` | [`Special Equipment`](#special-equipment) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Item No. |
| `Unit of Measure Code` | [`Item Unit of Measure`](08-stok.md#item-unit-of-measure) | Code ile eşleşir; Item No. = Item No. |

## ADCS User

El terminali kullanıcıları

> Tablo numarası 7710. SQL adı: Business Central'da `[ŞİRKET ADI$ADCS User$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$ADCS User]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 50 | Ad | 1 |
| `Password` | Text | 250 | El terminali parolası | 2 |

## Miniform Header

El terminali ekranları

> Tablo numarası 7700. SQL adı: Business Central'da `[ŞİRKET ADI$Miniform Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Miniform Header]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 30 | Açıklama | 11 |
| `No. of Records in List` | Integer |  | Listede gösterilecek kayıt sayısı | 12 |
| `Form Type` | Option |  | Form türü (0 Kart, 1 Seçim listesi, 2 Veri listesi, 3 Veri girişli liste) | 13 |
| `Start Miniform` | Boolean |  | Başlangıç formu | 15 |
| `Handling Codeunit` | Integer |  | Formu işleyen codeunit numarası | 20 |
| `Next Miniform` | Code | 20 | Sonraki form | 21 |
| `XMLin` | Blob |  | Gelen XML | 25 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Next Miniform` | [`Miniform Header`](#miniform-header) | Code ile eşleşir |

## Miniform Line

El terminali ekranının satırları

> Tablo numarası 7701. SQL adı: Business Central'da `[ŞİRKET ADI$Miniform Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Miniform Line]`.

**Birincil anahtar:** `Miniform Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Miniform Code` | Code | 20 | El terminali formu kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Area` | Option |  | Ekran bölümü (0 Başlık, 1 Gövde, 2 Alt bilgi) | 11 |
| `Field Type` | Option |  | Alanın türü (0 Metin, 1 Girdi, 2 Çıktı, 3 Yıldız) | 12 |
| `Table No.` | Integer |  | Tablo numarası | 13 |
| `Field No.` | Integer |  | Alan numarası | 14 |
| `Text` | Text | 30 | Metin | 15 |
| `Field Length` | Integer |  | Alan uzunluğu | 16 |
| `Call Miniform` | Code | 20 | Çağrılacak form | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Miniform Code` | [`Miniform Header`](#miniform-header) | Code ile eşleşir |
| `Call Miniform` | [`Miniform Header`](#miniform-header) | Code ile eşleşir |

## Miniform Function

El terminali ekranının işlevleri

> Tablo numarası 7703. SQL adı: Business Central'da `[ŞİRKET ADI$Miniform Function$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Miniform Function]`.

**Birincil anahtar:** `Miniform Code`, `Function Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Miniform Code` | Code | 20 | El terminali formu kodu | 1 |
| `Function Code` | Code | 20 | İşlev kodu | 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Miniform Code` | [`Miniform Header`](#miniform-header) | Code ile eşleşir |
| `Function Code` | [`Miniform Function Group`](#miniform-function-group) | Code ile eşleşir |

## Miniform Function Group

El terminali işlev tuşları

> Tablo numarası 7702. SQL adı: Business Central'da `[ŞİRKET ADI$Miniform Function Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Miniform Function Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 30 | Açıklama | 11 |
| `KeyDef` | Option |  | Tuş tanımı (0 Girdi, 1 Esc, 2 İlk, 3 Son, 4 Kod, 5 PgUp, 6 PgDn, 7 Satır yukarı, 8 Satır aşağı, 9 Sıfırla, 10 Defter) | 20 |

## Report Selection Warehouse

Depo belgelerinde kullanılacak raporlar

> Tablo numarası 7355. SQL adı: Business Central'da `[ŞİRKET ADI$Report Selection Warehouse$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Report Selection Warehouse]`.

**Birincil anahtar:** `Usage`, `Sequence`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Usage` | Enum |  | Kullanım yeri (0 Yerleştirme, 1 Toplama, 2 Taşıma, 3 Stok yerleştirme, 4 Stok toplama, 5 Stok taşıma, 6 Mal girişi, 7 Sevkiyat, 8 Kaydedilmiş giriş, 9 Kaydedilmiş sevkiyat) | 1 |
| `Sequence` | Code | 10 | Sıra | 2 |
| `Report ID` | Integer |  | Rapor numarası | 3 |
| `Report Caption` | Text | 250 | Rapor adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 4 |
