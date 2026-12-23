# Elektronik Belge Modülü

[← Ana sayfa](../README.md) · 7 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`E-Document`](#e-document) | E-belgeler: gönderilen ve alınan elektronik faturalar | 42 |
| [`E-Document Service`](#e-document-service) | E-belge hizmetleri (bağlanılan sağlayıcı ve biçim) | 27 |
| [`E-Document Service Status`](#e-document-service-status) | E-belgenin hizmet bazında durumu | 4 |
| [`E-Document Log`](#e-document-log) | E-belge durum günlüğü | 13 |
| [`E-Document Integration Log`](#e-document-integration-log) | E-belge hizmetiyle yapılan istek ve yanıtlar | 8 |
| [`E-Doc. Service Supported Type`](#e-doc-service-supported-type) | Hizmetin desteklediği belge türleri | 3 |
| [`E-Doc. Data Storage`](#e-doc-data-storage) | E-belge dosyalarının içeriği | 5 |

## E-Document

E-belgeler: gönderilen ve alınan elektronik faturalar

> Tablo numarası 6121. SQL adı: `[ŞİRKET ADI$E-Document$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

> E-Document Core uygulamasının tablosudur. Türkiye'deki e-Fatura çözümleri çoğunlukla iş ortağı eklentisidir ve kendi tablolarını kullanır.

> Tablodaki 45 alandan öne çıkan 42 alan listelenir.

**Birincil anahtar:** `Entry No`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No` | Integer |  | Kayıt numarası | 1 |
| `Document Record ID` | RecordId |  | Belgenin RecordID değeri | 2 |
| `Bill-to/Pay-to No.` | Code | 20 | Fatura kesilen müşteri veya ödeme yapılacak satıcı numarası | 3 |
| `Bill-to/Pay-to Name` | Text | 100 | Fatura kesilen müşteri veya ödeme yapılacak satıcı adı | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Document Type` | Enum |  | Belge türü | 6 |
| `Document Date` | Date |  | Belge tarihi | 7 |
| `Due Date` | Date |  | Vade tarihi | 8 |
| `Amount Incl. VAT` | Decimal |  | KDV dahil tutar | 9 |
| `Amount Excl. VAT` | Decimal |  | KDV hariç tutar | 10 |
| `Index In Batch` | Integer |  | Toplu gönderimdeki sıra | 11 |
| `Order No.` | Code | 20 | Sipariş numarası | 12 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 13 |
| `Direction` | Enum |  | Yön (0 Giden, 1 Gelen) | 14 |
| `Incoming E-Document No.` | Text | 50 | Gelen e-belge numarası | 15 |
| `Table ID` | Integer |  | Tablo numarası | 16 |
| `Table Name` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 17 |
| `Status` | Enum |  | Durum (0 Sürüyor, 1 İşlendi, 2 Hata, 3 İptal edildi) | 18 |
| `Document Sending Profile` | Code | 20 | Belge gönderme profili | 19 |
| `Source Type` | Enum |  | Kaynak türü (0 Müşteri, 1 Satıcı, 2 Lokasyon, 3 Şirket) | 20 |
| `Data Exch. Def. Code` | Code | 20 | Veri alışverişi tanımı kodu | 21 |
| `Receiving Company VAT Reg. No.` | Text | 20 | Alıcı şirketin vergi numarası | 22 |
| `Receiving Company GLN` | Code | 13 | Alıcı şirketin GLN'i | 23 |
| `Receiving Company Name` | Text | 150 | Alıcı şirketin adı | 24 |
| `Receiving Company Address` | Text | 200 | Alıcı şirketin adresi | 25 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 26 |
| `Workflow Code` | Code | 20 | İş akışı kodu | 27 |
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 28 |
| `Job Queue Entry ID` | Guid |  | İş kuyruğu kaydı | 29 |
| `Journal Line System ID` | Guid |  | Oluşan günlük satırının SystemId değeri | 30 |
| `Receiving Company Id` | Text | 250 | Alıcı şirketin hizmetteki kimliği | 31 |
| `Unstructured Data Entry No.` | Integer |  | Özgün dosyanın (PDF) veri kaydı numarası | 32 |
| `Structured Data Entry No.` | Integer |  | Yapısal verinin (XML) veri kaydı numarası | 33 |
| `Service` | Code | 20 | E-belge hizmeti kodu | 34 |
| `File Name` | Text | 256 | Dosya adı | 35 |
| `Service Integration` | Enum |  | Hizmet bağlantısı | 38 |
| `Source Details` | Text | 2048 | Kaynak ayrıntısı | 39 |
| `Additional Source Details` | Text | 2048 | Ek kaynak ayrıntısı | 40 |
| `Import Processing Status` | Enum |  | İçe alma aşaması (0 İşlenmedi, 1 Okunabilir, 2 Taslağa hazır, 3 Taslak hazır, 4 İşlendi); FlowField, SQL'de yok, kaynağı E-Document Service Status | 41 |
| `Receiving Company Reg. No.` | Text | 20 | Alıcı şirketin sicil numarası | 45 |
| `Clearance Date` | DateTime |  | Vergi idaresi onay zamanı | 60 |
| `Last Clearance Request Time` | DateTime |  | Son onay isteği zamanı | 61 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Code ile eşleşir |
| `Data Exch. Def. Code` | [`Data Exch. Def`](21-sistem.md#data-exch-def) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Workflow Code` | [`Workflow`](21-sistem.md#workflow) | Code ile eşleşir |
| `Job Queue Entry ID` | [`Job Queue Entry`](21-sistem.md#job-queue-entry) | ID ile eşleşir |
| `Unstructured Data Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Entry No. ile eşleşir |
| `Structured Data Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Entry No. ile eşleşir |
| `Service` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |

## E-Document Service

E-belge hizmetleri (bağlanılan sağlayıcı ve biçim)

> Tablo numarası 6103. SQL adı: `[ŞİRKET ADI$E-Document Service$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

> Tablodaki 35 alandan öne çıkan 27 alan listelenir.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Document Format` | Enum |  | Belge biçimi | 3 |
| `Service Integration` | Enum |  | Hizmet bağlantısı; kaldırılacak | 4 |
| `Use Batch Processing` | Boolean |  | Toplu işle | 5 |
| `Update Order` | Boolean |  | Siparişi güncelle | 6 |
| `Create Journal Lines` | Boolean |  | Günlük satırı oluştur | 7 |
| `Validate Receiving Company` | Boolean |  | Alıcı şirketi doğrula | 8 |
| `Resolve Unit Of Measure` | Boolean |  | Ölçü birimini bul | 9 |
| `Lookup Item Reference` | Boolean |  | Ürün referansına bak | 10 |
| `Lookup Item GTIN` | Boolean |  | GTIN'e (barkoda) bak | 11 |
| `Lookup Account Mapping` | Boolean |  | Hesap eşlemesine bak | 12 |
| `Validate Line Discount` | Boolean |  | Satır iskontosunu doğrula | 13 |
| `Apply Invoice Discount` | Boolean |  | Fatura iskontosunu uygula | 14 |
| `Verify Totals` | Boolean |  | Toplamları doğrula | 15 |
| `General Journal Template Name` | Code | 10 | Genel günlük şablonu adı | 16 |
| `General Journal Batch Name` | Code | 10 | Genel günlük grubu adı | 17 |
| `Auto Import` | Boolean |  | Kendiliğinden içe al | 18 |
| `Import Start Time` | Time |  | İçe alma başlangıç saati | 19 |
| `Import Minutes between runs` | Integer |  | İçe almalar arası dakika | 20 |
| `Batch Mode` | Enum |  | Toplu gönderim biçimi | 21 |
| `Batch Threshold` | Integer |  | Toplu gönderim eşiği | 22 |
| `Batch Start Time` | Time |  | Toplu gönderim başlangıç saati | 23 |
| `Batch Minutes between runs` | Integer |  | Toplu gönderimler arası dakika | 24 |
| `Service Integration V2` | Enum |  | Hizmet bağlantısı | 27 |
| `Import Process` | Enum |  | İçe alma süreci | 31 |
| `Embed PDF in export` | Boolean |  | PDF'i dosyaya göm | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `General Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `General Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = General Journal Template Name |

## E-Document Service Status

E-belgenin hizmet bazında durumu

> Tablo numarası 6138. SQL adı: `[ŞİRKET ADI$E-Document Service Status$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No`, `E-Document Service Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No` | Integer |  | E-belge kayıt numarası | 1 |
| `E-Document Service Code` | Code | 20 | E-belge hizmeti kodu | 2 |
| `Status` | Enum |  | Durum | 3 |
| `Import Processing Status` | Enum |  | İçe alma aşaması (0 İşlenmedi, 1 Okunabilir, 2 Taslağa hazır, 3 Taslak hazır, 4 İşlendi) | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `E-Document Service Code` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |

## E-Document Log

E-belge durum günlüğü

> Tablo numarası 6124. SQL adı: `[ŞİRKET ADI$E-Document Log$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `E-Doc. Entry No` | Integer |  | E-belge kayıt numarası | 2 |
| `Service Code` | Code | 20 | Hizmet kodu | 3 |
| `E-Doc. Data Storage Entry No.` | Integer |  | Veri kaydı numarası | 4 |
| `E-Doc. Data Storage Size` | Integer |  | Veri boyutu; FlowField, SQL'de yok, kaynağı E-Doc. Data Storage | 5 |
| `Status` | Enum |  | Durum | 6 |
| `Service Integration` | Enum |  | Hizmet bağlantısı; kaldırılacak | 7 |
| `Document Type` | Enum |  | Belge türü | 8 |
| `Document No.` | Code | 20 | Belge numarası | 9 |
| `Service Integration V2` | Enum |  | Hizmet bağlantısı | 10 |
| `Document Format` | Enum |  | Belge biçimi | 11 |
| `Processing Status` | Enum |  | İşleme aşaması (0 İşlenmedi, 1 Okunabilir, 2 Taslağa hazır, 3 Taslak hazır, 4 İşlendi) | 12 |
| `Step Undone` | Boolean |  | Adım geri alındı | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Doc. Entry No` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `Service Code` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |
| `E-Doc. Data Storage Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Entry No. ile eşleşir |

## E-Document Integration Log

E-belge hizmetiyle yapılan istek ve yanıtlar

> Tablo numarası 6127. SQL adı: `[ŞİRKET ADI$E-Document Integration Log$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `E-Doc. Entry No` | Integer |  | E-belge kayıt numarası | 2 |
| `Service Code` | Code | 20 | Hizmet kodu | 3 |
| `Request Blob` | Blob |  | Gönderilen istek içeriği | 4 |
| `Response Blob` | Blob |  | Gelen yanıt içeriği | 5 |
| `Response Status` | Integer |  | HTTP yanıt kodu | 6 |
| `Method` | Text | 10 | HTTP yöntemi | 8 |
| `Request URL` | Text | 2048 | İstek adresi | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Doc. Entry No` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `Service Code` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |

## E-Doc. Service Supported Type

Hizmetin desteklediği belge türleri

> Tablo numarası 6122. SQL adı: `[ŞİRKET ADI$E-Doc_ Service Supported Type$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Service Code`, `Source Document Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Service Code` | Code | 20 | E-belge hizmeti kodu | 1 |
| `Source Document Type` | Enum |  | Kaynak belge türü | 2 |
| `Direction` | Enum |  | Yön (0 İkisi, 1 Giden, 2 Gelen) | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Service Code` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |

## E-Doc. Data Storage

E-belge dosyalarının içeriği

> Tablo numarası 6125. SQL adı: `[ŞİRKET ADI$E-Doc_ Data Storage$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Data Storage` | Blob |  | Dosya içeriği | 2 |
| `Data Storage Size` | Integer |  | Dosya boyutu | 3 |
| `Name` | Text | 256 | Ad | 5 |
| `File Format` | Enum |  | Dosya biçimi (0 Belirtilmedi, 1 PDF, 2 XML, 3 JSON) | 7 |
