# Elektronik Belge Modülü

[← Ana sayfa](../README.md) · 50 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`E-Document`](#e-document) | E-belgeler: gönderilen ve alınan elektronik faturalar | 57 |
| [`E-Document Service`](#e-document-service) | E-belge hizmetleri (bağlanılan sağlayıcı ve biçim) | 35 |
| [`E-Document Service Status`](#e-document-service-status) | E-belgenin hizmet bazında durumu | 4 |
| [`E-Document Log`](#e-document-log) | E-belge durum günlüğü | 13 |
| [`E-Document Integration Log`](#e-document-integration-log) | E-belge hizmetiyle yapılan istek ve yanıtlar | 8 |
| [`E-Doc. Service Supported Type`](#e-doc-service-supported-type) | Hizmetin desteklediği belge türleri | 5 |
| [`E-Doc. Data Storage`](#e-doc-data-storage) | E-belge dosyalarının içeriği | 5 |
| [`E-Doc. Service Data Exch. Def.`](#e-doc-service-data-exch-def) | E-belge hizmetinin belge türüne göre veri tanımları | 6 |
| [`E-Doc. Mapping`](#e-doc-mapping) | E-belgede değer dönüştürme kuralları | 13 |
| [`E-Doc. Mapping Log`](#e-doc-mapping-log) | E-belgede uygulanan değer dönüşümleri | 9 |
| [`E-Doc. Record Link`](#e-doc-record-link) | E-belge taslağı ile oluşan kayıtların bağı | 6 |
| [`E-Document Purchase Header`](#e-document-purchase-header) | Gelen e-faturadan okunan taslak alış belgesi başlığı | 43 |
| [`E-Document Purchase Line`](#e-document-purchase-line) | Gelen e-faturadan okunan taslak alış belgesi satırları | 23 |
| [`E-Document Header Mapping`](#e-document-header-mapping) | Gelen belge başlığının eşleştirildiği satıcı ve sipariş | 3 |
| [`E-Document Line Mapping`](#e-document-line-mapping) | Gelen belge satırının eşleştirildiği stok, hesap ve boyutlar | 12 |
| [`E-Document Line - Field`](#e-document-line---field) | Taslak alış satırının ek alan değerleri | 10 |
| [`ED Purchase Line Field Setup`](#ed-purchase-line-field-setup) | Taslak alış satırında gösterilen ek alanlar | 2 |
| [`E-Doc. Purchase Line History`](#e-doc-purchase-line-history) | Kaydedilmiş alış satırlarından öğrenilen satır eşleşmeleri | 5 |
| [`E-Doc. Vendor Assign. History`](#e-doc-vendor-assign-history) | Kaydedilmiş faturalardan öğrenilen satıcı eşleşmeleri | 7 |
| [`E-Doc. PO Matching Setup`](#e-doc-po-matching-setup) | E-belgeyi siparişle eşleştirme ayarları | 4 |
| [`E-Doc. Purchase Line PO Match`](#e-doc-purchase-line-po-match) | Taslak alış satırı ile sipariş satırının eşleşmesi | 3 |
| [`E-Doc. Finalized PO Match`](#e-doc-finalized-po-match) | Kesinleşen e-belge ve sipariş eşleşmeleri | 3 |
| [`E-Doc. Imported Line`](#e-doc-imported-line) | Siparişle eşleştirilecek içe alınmış satırlar | 12 |
| [`E-Doc. Order Match`](#e-doc-order-match) | E-belge satırı ile sipariş satırı eşleştirmesi | 14 |
| [`E-Document Sales Header`](#e-document-sales-header) | Gelen e-siparişten okunan taslak satış belgesi başlığı | 32 |
| [`E-Document Sales Line`](#e-document-sales-line) | Gelen e-siparişten okunan taslak satış belgesi satırları | 25 |
| [`E-Document Message`](#e-document-message) | E-belgeyle ilgili gönderilen ve alınan yanıt iletileri | 15 |
| [`E-Doc. External Reference`](#e-doc-external-reference) | E-belgenin dış sistemdeki referansları | 5 |
| [`E-Doc. Payment Occurrence`](#e-doc-payment-occurrence) | E-belgenin ödeme olayları | 15 |
| [`E-Document Notification`](#e-document-notification) | E-belge taslağında gösterilen bildirimler | 6 |
| [`Service Participant`](#service-participant) | E-belge hizmetinde müşteri ve satıcıların ağ kimlikleri | 4 |
| [`Continia Connection Setup`](#continia-connection-setup) | Continia e-belge bağlantısının ayarı | 9 |
| [`Continia Participation`](#continia-participation) | Continia üzerinden e-belge ağına yapılan kayıtlar | 24 |
| [`Continia Activated Net. Prof.`](#continia-activated-net-prof) | Continia kaydında açılan belge profilleri | 11 |
| [`Continia Network Profile`](#continia-network-profile) | Continia'nın desteklediği belge profilleri | 9 |
| [`Continia Network Identifier`](#continia-network-identifier) | Continia'nın desteklediği kimlik türleri | 11 |
| [`E-Doc. Ext. Connection Setup`](#e-doc-ext-connection-setup) | Pagero e-belge bağlantısının ayarı | 12 |
| [`SignUp Connection Setup`](#signup-connection-setup) | SignUp e-belge bağlantısının ayarı | 11 |
| [`SignUp Metadata Profile`](#signup-metadata-profile) | SignUp belge profilleri | 6 |
| [`Logiq Connection Setup`](#logiq-connection-setup) | Logiq e-belge bağlantısının ayarı | 6 |
| [`Logiq Connection User Setup`](#logiq-connection-user-setup) | Logiq bağlantısının kullanıcı ayarları | 10 |
| [`B2Brouter Setup`](#b2brouter-setup) | B2Brouter e-belge bağlantısının ayarı | 4 |
| [`ForNAV Peppol Setup`](#fornav-peppol-setup) | ForNAV Peppol bağlantısının ayarı | 24 |
| [`ForNAV Incoming E-Document`](#fornav-incoming-e-document) | ForNAV üzerinden gelen e-belgeler | 11 |
| [`Connection Setup`](#connection-setup) | Avalara e-belge bağlantısının ayarı | 13 |
| [`Activation Header`](#activation-header) | Avalara e-fatura etkinleştirmeleri | 14 |
| [`Activation Mandate`](#activation-mandate) | Avalara etkinleştirmesinin ülke zorunlulukları | 9 |
| [`OneDrive Setup`](#onedrive-setup) | E-belgeyi OneDrive'dan alma ayarı | 8 |
| [`Outlook Setup`](#outlook-setup) | E-belgeyi Outlook posta kutusundan alma ayarı | 10 |
| [`Sharepoint Setup`](#sharepoint-setup) | E-belgeyi SharePoint'ten alma ayarı | 8 |

## E-Document

E-belgeler: gönderilen ve alınan elektronik faturalar

> Tablo numarası 6121. SQL adı: `[ŞİRKET ADI$E-Document$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

> E-Document Core uygulamasının tablosudur. Türkiye'deki e-Fatura çözümleri çoğunlukla iş ortağı eklentisidir ve kendi tablolarını kullanır.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Connector - Avalara `$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4`; E-Document Connector - Continia `$31ef535a-1182-4354-98e8-e0e66a587055`; E-Document Connector - Pagero `$d852a468-263e-49e5-bfda-f09e33342b89`; E-Document Connector - SignUp `$b56171bd-9a8e-47ad-a527-99f476d5af83`; E-Document Connector - Logiq `$f4a198ad-cd8c-44bb-aff1-814e0e28ab79`; E-Document Connector - B2Brouter `$b4305a63-f987-425b-8520-ca9ccf7b22b6`; E-Document Connector - FORNAV `$0addc017-80c4-40ad-bac6-5852f4fc4c55`; E-Document Connector - Microsoft 365 `$ec6b3b0e-f983-408b-8476-bafb4368ecbc`.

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
| `Service Integration` | Enum |  | Hizmet bağlantısı (0 Bağlantı yok, 6361 Pagero, 6370 Avalara, 6381 OneDrive, 6382 SharePoint, 6383 Outlook, 6390 Continia, 6410 ForNAV, 6432 Logiq, 6440 ExFlow E-Invoicing, 6490 B2Brouter) | 38 |
| `Source Details` | Text | 2048 | Kaynak ayrıntısı | 39 |
| `Additional Source Details` | Text | 2048 | Ek kaynak ayrıntısı | 40 |
| `Import Processing Status` | Enum |  | İçe alma aşaması (0 İşlenmedi, 1 Okunabilir, 2 Taslağa hazır, 3 Taslak hazır, 4 İşlendi); FlowField, SQL'de yok, kaynağı E-Document Service Status | 41 |
| `Structure Data Impl.` | Enum |  | Yapısal veriye dönüştürme yöntemi (0 Belirtilmedi, 1 Zaten yapısal, 2 Azure Document Intelligence, 3 Dil modeliyle okuma) | 42 |
| `Read into Draft Impl.` | Enum |  | Taslağa okuma yöntemi (0 Belirtilmedi, 1 Boş taslak, 2 Azure Document Intelligence, 3 PEPPOL, 4 Dil modeli, 5 Veri değişimi (alış)) | 43 |
| `Process Draft Impl.` | Enum |  | Taslağı işleme yöntemi (0 Satınalma belgesi, 1 Satınalma faturası, 2 Satınalma alacak dekontu, 3 Satış siparişi) | 44 |
| `Receiving Company Reg. No.` | Text | 20 | Alıcı şirketin sicil numarası | 45 |
| `Clearance Date` | DateTime |  | Vergi idaresi onay zamanı | 60 |
| `Last Clearance Request Time` | DateTime |  | Son onay isteği zamanı | 61 |
| `Avalara Document Id` | Text | 50 | Avalara belge kimliği; E-Document Connector - Avalara eklentisi | 6373 |
| `Avalara Response Value` | Text | 100 | Avalara yanıt değeri; E-Document Connector - Avalara eklentisi | 6374 |
| `Continia Document Id` | Guid |  | Continia belge kimliği; E-Document Connector - Continia eklentisi | 6391 |
| `File Id` | Text | 50 | Dosya kimliği; E-Document Connector - Pagero eklentisi | 6361 |
| `Document Id` | Text | 50 | Belge kimliği; E-Document Connector - Pagero eklentisi | 6363 |
| `SignUp Document Id` | Text | 50 | SignUp belge kimliği; E-Document Connector - SignUp eklentisi | 6440 |
| `Logiq External Document Id` | Text | 50 | Logiq belge kimliği; E-Document Connector - Logiq eklentisi | 6430 |
| `B2Brouter File Id` | Integer |  | B2Brouter dosya kimliği; E-Document Connector - B2Brouter eklentisi | 6490 |
| `ForNAV Edoc. ID` | Text | 80 | ForNAV e-belge kimliği; E-Document Connector - FORNAV eklentisi | 6410 |
| `Outlook Mail Message Id` | Text | 2048 | Outlook ileti kimliği; E-Document Connector - Microsoft 365 eklentisi | 6381 |
| `Outlook Message Attachment Id` | Text | 2048 | Outlook ek kimliği; E-Document Connector - Microsoft 365 eklentisi | 6383 |
| `Drive Item Id` | Text | 2048 | OneDrive/SharePoint dosya kimliği; E-Document Connector - Microsoft 365 eklentisi | 6384 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Code ile eşleşir |
| `Data Exch. Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Workflow Code` | [`Workflow`](21-sistem.md#workflow) | Code ile eşleşir |
| `Job Queue Entry ID` | [`Job Queue Entry`](21-sistem.md#job-queue-entry) | ID ile eşleşir |
| `Unstructured Data Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Entry No. ile eşleşir |
| `Structured Data Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Entry No. ile eşleşir |
| `Service` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |

## E-Document Service

E-belge hizmetleri (bağlanılan sağlayıcı ve biçim)

> Tablo numarası 6103. SQL adı: `[ŞİRKET ADI$E-Document Service$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Document Format` | Enum |  | Belge biçimi (0 Veri değişimi, 1 PEPPOL BIS 3.0) | 3 |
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
| `Batch Mode` | Enum |  | Toplu gönderim biçimi (1 Eşiğe ulaşınca, 2 Yinelenen) | 21 |
| `Batch Threshold` | Integer |  | Toplu gönderim eşiği | 22 |
| `Batch Start Time` | Time |  | Toplu gönderim başlangıç saati | 23 |
| `Batch Minutes between runs` | Integer |  | Toplu gönderimler arası dakika | 24 |
| `Batch Recurrent Job Id` | Guid |  | Toplu gönderim işinin kimliği | 25 |
| `Import Recurrent Job Id` | Guid |  | İçe alma işinin kimliği | 26 |
| `Service Integration V2` | Enum |  | Hizmet bağlantısı (0 Bağlantı yok, 6361 Pagero, 6370 Avalara, 6381 OneDrive, 6382 SharePoint, 6383 Outlook, 6390 Continia, 6410 ForNAV, 6432 Logiq, 6440 ExFlow E-Invoicing, 6490 B2Brouter) | 27 |
| `Import Process` | Enum |  | İçe alma süreci (0 Sürüm 1.0, 1 Sürüm 2.0) | 31 |
| `Automatic Import Processing` | Enum |  | Gelen belge kendiliğinden işlensin (0 Evet, 1 Hayır) | 32 |
| `Read into Draft Impl.` | Enum |  | Taslağa okuma yöntemi (0 Belirtilmedi, 1 Boş taslak, 2 Azure Document Intelligence, 3 PEPPOL, 4 Dil modeli, 5 Veri değişimi (alış)) | 33 |
| `Embed PDF in export` | Boolean |  | PDF'i dosyaya göm | 40 |
| `Export Eligibility Evaluator` | Enum |  | Gönderilecek belgeyi seçen uygulama | 41 |
| `Item Charge E-Invoice Mapping` | Enum |  | Ek maliyetin e-faturada gösterimi (0 Otomatik, 1 Belge düzeyinde indirim/ek ücret, 2 Satır düzeyinde indirim/ek ücret, 3 Birim kodlu fatura satırı) | 42 |
| `Verify Purch. Total Amounts` | Boolean |  | Alış toplamlarını doğrula | 60 |
| `Processing Customizations` | Enum |  | İşleme özelleştirmesi | 61 |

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
| `Service Integration V2` | Enum |  | Hizmet bağlantısı (0 Bağlantı yok, 6361 Pagero, 6370 Avalara, 6381 OneDrive, 6382 SharePoint, 6383 Outlook, 6390 Continia, 6410 ForNAV, 6432 Logiq, 6440 ExFlow E-Invoicing, 6490 B2Brouter) | 10 |
| `Document Format` | Enum |  | Belge biçimi (0 Veri değişimi, 1 PEPPOL BIS 3.0) | 11 |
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

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Connector - SignUp `$b56171bd-9a8e-47ad-a527-99f476d5af83`.

**Birincil anahtar:** `E-Document Service Code`, `Source Document Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Service Code` | Code | 20 | E-belge hizmeti kodu | 1 |
| `Source Document Type` | Enum |  | Kaynak belge türü | 2 |
| `Direction` | Enum |  | Yön (0 İkisi, 1 Giden, 2 Gelen) | 3 |
| `Profile Id` | Integer |  | Profil kimliği; E-Document Connector - SignUp eklentisi | 6440 |
| `Profile Name` | Text | 250 | Profil adı; FlowField, SQL'de yok, kaynağı SignUp Metadata Profile; E-Document Connector - SignUp eklentisi | 6441 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Service Code` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |
| `Profile Id` | [`SignUp Metadata Profile`](#signup-metadata-profile) | Profile ID ile eşleşir |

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

## E-Doc. Service Data Exch. Def.

E-belge hizmetinin belge türüne göre veri tanımları

> Tablo numarası 6139. SQL adı: `[ŞİRKET ADI$E-Doc_ Service Data Exch_ Def_$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Format Code`, `Document Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Format Code` | Code | 20 | E-belge biçimi kodu | 1 |
| `Document Type` | Enum |  | Belge türü | 2 |
| `Impt. Data Exchange Def. Code` | Code | 20 | İçe alma veri tanımı kodu | 3 |
| `Impt. Data Exchange Def. Name` | Text | 100 | İçe alma veri tanımı adı; FlowField, SQL'de yok, kaynağı Data Exch. Def | 4 |
| `Expt. Data Exchange Def. Code` | Code | 20 | Gönderme veri tanımı kodu | 5 |
| `Expt. Data Exchange Def. Name` | Text | 100 | Gönderme veri tanımı adı; FlowField, SQL'de yok, kaynağı Data Exch. Def | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Impt. Data Exchange Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |
| `Expt. Data Exchange Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |

## E-Doc. Mapping

E-belgede değer dönüştürme kuralları

> Tablo numarası 6118. SQL adı: `[ŞİRKET ADI$E-Doc_ Mapping$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Code`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Table ID` | Integer |  | Tablo numarası | 3 |
| `Table ID Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 4 |
| `Field ID` | Integer |  | Alan numarası | 5 |
| `Field ID Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 6 |
| `Transformation Rule` | Code | 20 | Dönüştürme kuralı | 7 |
| `Find Value` | Text | 250 | Aranan değer | 8 |
| `Replace Value` | Text | 250 | Yerine yazılan değer | 9 |
| `Indent` | Integer |  | Girinti | 10 |
| `Used` | Boolean |  | Kullanıldı | 11 |
| `Line No.` | Integer |  | Satır numarası | 12 |
| `For Import` | Boolean |  | İçe alma için | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |
| `Transformation Rule` | [`Transformation Rule`](23-veri-entegrasyon.md#transformation-rule) | Code ile eşleşir |

## E-Doc. Mapping Log

E-belgede uygulanan değer dönüşümleri

> Tablo numarası 6123. SQL adı: `[ŞİRKET ADI$E-Doc_ Mapping Log$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `E-Doc Log Entry No.` | Integer |  | E-belge günlük kaydı numarası | 2 |
| `E-Doc Entry No.` | Integer |  | E-belge kayıt numarası | 3 |
| `Table ID` | Integer |  | Tablo numarası | 4 |
| `Table ID Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 5 |
| `Field ID` | Integer |  | Alan numarası | 6 |
| `Field ID Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 7 |
| `Find Value` | Text | 250 | Aranan değer | 8 |
| `Replace Value` | Text | 250 | Yerine yazılan değer | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Doc Log Entry No.` | [`E-Document Log`](#e-document-log) | Entry No. ile eşleşir |
| `E-Doc Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |

## E-Doc. Record Link

E-belge taslağı ile oluşan kayıtların bağı

> Tablo numarası 6141. SQL adı: `[ŞİRKET ADI$E-Doc_ Record Link$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 2 |
| `Source Table No.` | Integer |  | Kaynak tablo numarası | 3 |
| `Source SystemId` | Guid |  | Kaynak kaydın SystemId değeri | 4 |
| `Target Table No.` | Integer |  | Hedef tablo numarası | 5 |
| `Target SystemId` | Guid |  | Hedef kaydın SystemId değeri | 6 |

## E-Document Purchase Header

Gelen e-faturadan okunan taslak alış belgesi başlığı

> Tablo numarası 6100. SQL adı: `[ŞİRKET ADI$E-Document Purchase Header$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 1 |
| `Customer Company Name` | Text | 250 | Belgede yazan alıcı şirket adı | 2 |
| `Customer Company Id` | Text | 250 | Belgede yazan alıcı şirket kimliği | 3 |
| `Purchase Order No.` | Text | 100 | Satınalma siparişi numarası | 4 |
| `Sales Invoice No.` | Text | 100 | Satıcının fatura numarası | 5 |
| `Invoice Date` | Date |  | Fatura tarihi | 6 |
| `Due Date` | Date |  | Vade tarihi | 7 |
| `Document Date` | Date |  | Belge tarihi | 8 |
| `Vendor Company Name` | Text | 250 | Belgede yazan satıcı adı | 9 |
| `Vendor Address` | Text | 250 | Satıcının adresi | 10 |
| `Vendor Address Recipient` | Text | 250 | Satıcı adresindeki kişi | 11 |
| `Customer Address` | Text | 250 | Alıcının adresi | 12 |
| `Customer Address Recipient` | Text | 250 | Alıcı adresindeki kişi | 13 |
| `Billing Address` | Text | 250 | Fatura adresi | 14 |
| `Billing Address Recipient` | Text | 250 | Fatura adresindeki kişi | 15 |
| `Shipping Address` | Text | 250 | Teslim adresi | 16 |
| `Shipping Address Recipient` | Text | 250 | Teslim adresindeki kişi | 17 |
| `Sub Total` | Decimal |  | Ara toplam | 18 |
| `Total Discount` | Decimal |  | Toplam iskonto | 19 |
| `Total VAT` | Decimal |  | Toplam KDV | 20 |
| `Total` | Decimal |  | Toplam | 21 |
| `Amount Due` | Decimal |  | Ödenecek tutar | 22 |
| `Previous Unpaid Balance` | Decimal |  | Önceki ödenmemiş bakiye | 23 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 24 |
| `Remittance Address` | Text | 250 | Ödeme adresi | 25 |
| `Remittance Address Recipient` | Text | 250 | Ödeme adresindeki kişi | 26 |
| `Service Address` | Text | 250 | Hizmet adresi | 27 |
| `Service Address Recipient` | Text | 250 | Hizmet adresindeki kişi | 28 |
| `Service Start Date` | Date |  | Hizmet başlangıç tarihi | 29 |
| `Service End Date` | Date |  | Hizmet bitiş tarihi | 30 |
| `Vendor VAT Id` | Text | 100 | Satıcının vergi numarası | 31 |
| `Customer VAT Id` | Text | 100 | Alıcının vergi numarası | 32 |
| `Payment Terms` | Text | 250 | Ödeme koşulları | 33 |
| `Customer GLN` | Text | 13 | Alıcının GLN'i | 34 |
| `Vendor GLN` | Text | 13 | Satıcının GLN'i | 35 |
| `Vendor External Id` | Text | 250 | Satıcının dış kimliği | 36 |
| `Vendor Contact Name` | Text | 250 | Satıcının ilgili kişisi | 37 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 38 |
| `Applies-to Doc. No.` | Text | 100 | Kapatılacak belge numarası | 39 |
| `Vendor Invoice No.` | Text | 100 | Satıcının fatura numarası | 40 |
| `Several Invoices Referenced` | Boolean |  | Birden çok faturaya başvuruyor | 41 |
| `[BC] Vendor No.` | Code | 20 | Eşleşen satıcı kartı | 101 |
| `[BC] Purchase Order No.` | Code | 20 | Eşleşen satınalma siparişi | 102 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `[BC] Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `[BC] Purchase Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir |

## E-Document Purchase Line

Gelen e-faturadan okunan taslak alış belgesi satırları

> Tablo numarası 6101. SQL adı: `[ŞİRKET ADI$E-Document Purchase Line$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Date` | Date |  | Tarih | 3 |
| `Product Code` | Text | 100 | Belgede yazan ürün kodu | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Quantity` | Decimal |  | Miktar | 6 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 7 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 8 |
| `Sub Total` | Decimal |  | Ara toplam | 9 |
| `Total Discount` | Decimal |  | Toplam iskonto | 10 |
| `VAT Rate` | Decimal |  | KDV oranı | 11 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 12 |
| `[BC] Purchase Line Type` | Enum |  | Oluşacak alış satırının türü (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 101 |
| `[BC] Purchase Type No.` | Code | 20 | Oluşacak alış satırının stok veya hesap numarası | 102 |
| `[BC] Unit of Measure` | Code | 20 | Oluşacak satırın ölçü birimi | 103 |
| `[BC] Deferral Code` | Code | 10 | Oluşacak satırın erteleme şablonu | 104 |
| `[BC] Shortcut Dimension 1 Code` | Code | 20 | Oluşacak satırın 1. kısayol boyutu | 105 |
| `[BC] Shortcut Dimension 2 Code` | Code | 20 | Oluşacak satırın 2. kısayol boyutu | 106 |
| `[BC] Item Reference No.` | Code | 50 | Oluşacak satırın ürün referansı | 107 |
| `[BC] Variant Code` | Code | 10 | Oluşacak satırın varyantı | 108 |
| `[BC] Dimension Set ID` | Integer |  | Oluşacak satırın boyut kümesi | 109 |
| `[BC] VAT Prod. Posting Group` | Code | 20 | Oluşacak satırın KDV ürün grubu | 110 |
| `E-Doc. Purch. Line History Id` | Integer |  | Yararlanılan geçmiş satır eşleşmesi | 201 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `[BC] Purchase Type No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; [BC] Purchase Line Type = boş iken |
| `[BC] Purchase Type No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; [BC] Purchase Line Type = G/L Account iken |
| `[BC] Purchase Type No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; [BC] Purchase Line Type = Fixed Asset iken |
| `[BC] Purchase Type No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; [BC] Purchase Line Type = Charge (Item) iken |
| `[BC] Purchase Type No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; [BC] Purchase Line Type = Item iken |
| `[BC] Purchase Type No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; [BC] Purchase Line Type = Resource iken |
| `[BC] Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `[BC] Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `[BC] Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `[BC] Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `[BC] Item Reference No.` | [`Item Reference`](08-stok.md#item-reference) | Reference No. ile eşleşir; Unit of Measure = [BC] Unit of Measure; Variant Code = [BC] Variant Code |
| `[BC] Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = [BC] Purchase Type No. |
| `[BC] Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | anahtarla eşleşir |
| `[BC] VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `E-Doc. Purch. Line History Id` | [`E-Doc. Purchase Line History`](#e-doc-purchase-line-history) | Entry No. ile eşleşir |

## E-Document Header Mapping

Gelen belge başlığının eşleştirildiği satıcı ve sipariş

> Tablo numarası 6102. SQL adı: `[ŞİRKET ADI$E-Document Header Mapping$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 1 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 2 |
| `Purchase Order No.` | Code | 20 | Satınalma siparişi numarası | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Purchase Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir |

## E-Document Line Mapping

Gelen belge satırının eşleştirildiği stok, hesap ve boyutlar

> Tablo numarası 6105. SQL adı: `[ŞİRKET ADI$E-Document Line Mapping$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Purchase Line Type` | Enum |  | Alış satırının türü (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 3 |
| `Purchase Type No.` | Code | 20 | Alış satırının stok veya hesap numarası | 4 |
| `Unit of Measure` | Code | 20 | Ölçü birimi | 5 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 6 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 8 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 9 |
| `Item Reference No.` | Code | 50 | Ürün referans numarası | 10 |
| `Variant Code` | Code | 10 | Varyant kodu | 11 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 12 |
| `E-Doc. Purch. Line History Id` | Integer |  | Yararlanılan geçmiş satır eşleşmesi | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `Purchase Type No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Purchase Line Type = boş iken |
| `Purchase Type No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Purchase Line Type = G/L Account iken |
| `Purchase Type No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Purchase Line Type = Fixed Asset iken |
| `Purchase Type No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; Purchase Line Type = Charge (Item) iken |
| `Purchase Type No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; Purchase Line Type = Item iken |
| `Purchase Type No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; Purchase Line Type = Resource iken |
| `Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Deferral Code` | [`Deferral Template`](01-finans.md#deferral-template) | Deferral Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Item Reference No.` | [`Item Reference`](08-stok.md#item-reference) | Reference No. ile eşleşir; Unit of Measure = Unit of Measure; Variant Code = Variant Code |
| `Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = Purchase Type No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `E-Doc. Purch. Line History Id` | [`E-Doc. Purchase Line History`](#e-doc-purchase-line-history) | Entry No. ile eşleşir |

## E-Document Line - Field

Taslak alış satırının ek alan değerleri

> Tablo numarası 6110. SQL adı: `[ŞİRKET ADI$E-Document Line - Field$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No.`, `Line No.`, `Field No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Field No.` | Integer |  | Alan numarası | 3 |
| `Text Value` | Text | 2048 | Metin değeri | 4 |
| `Decimal Value` | Decimal |  | Ondalık değer | 5 |
| `Date Value` | Date |  | Tarih değeri | 6 |
| `Boolean Value` | Boolean |  | Evet/hayır değeri | 7 |
| `Code Value` | Code | 2048 | Kod değeri | 8 |
| `Integer Value` | Integer |  | Tam sayı değeri | 9 |
| `E-Document Service` | Code | 20 | E-belge hizmeti; FlowField, SQL'de yok, kaynağı E-Document | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |

## ED Purchase Line Field Setup

Taslak alış satırında gösterilen ek alanlar

> Tablo numarası 6112. SQL adı: `[ŞİRKET ADI$ED Purchase Line Field Setup$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Field No.`, `E-Document Service`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Field No.` | Integer |  | Alan numarası | 1 |
| `E-Document Service` | Code | 20 | E-belge hizmeti | 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Service` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |

## E-Doc. Purchase Line History

Kaydedilmiş alış satırlarından öğrenilen satır eşleşmeleri

> Tablo numarası 6140. SQL adı: `[ŞİRKET ADI$E-Doc_ Purchase Line History$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 2 |
| `Product Code` | Text | 100 | Belgede yazan ürün kodu | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Purch. Inv. Line SystemId` | Guid |  | Kaydedilmiş fatura satırının SystemId değeri | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Purch. Inv. Line SystemId` | [`Purch. Inv. Line`](06-satinalma.md#purch-inv-line) | SystemId ile eşleşir |

## E-Doc. Vendor Assign. History

Kaydedilmiş faturalardan öğrenilen satıcı eşleşmeleri

> Tablo numarası 6108. SQL adı: `[ŞİRKET ADI$E-Doc_ Vendor Assign_ History$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Vendor Company Name` | Text | 250 | Belgede yazan satıcı adı | 2 |
| `Vendor Address` | Text | 250 | Satıcının adresi | 3 |
| `Vendor VAT Id` | Text | 100 | Satıcının vergi numarası | 4 |
| `Vendor GLN` | Text | 13 | Satıcının GLN'i | 5 |
| `Purch. Inv. Header SystemId` | Guid |  | Kaydedilmiş faturanın SystemId değeri | 20 |
| `Vendor No From Purch. Header` | Code | 20 | Faturadaki satıcı numarası; FlowField, SQL'de yok, kaynağı Purch. Inv. Header | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Purch. Inv. Header SystemId` | [`Purch. Inv. Header`](06-satinalma.md#purch-inv-header) | SystemId ile eşleşir |

## E-Doc. PO Matching Setup

E-belgeyi siparişle eşleştirme ayarları

> Tablo numarası 6116. SQL adı: `[ŞİRKET ADI$E-Doc_ PO Matching Setup$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Integer |  | Kayıt numarası | 1 |
| `PO Matching Config. Receipt` | Enum |  | Siparişle eşleşmede mal girişi kuralı (0 Her zaman sor, 1 Kayıtta her zaman teslim al, 2 Kayıtta hiç teslim alma) | 2 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 3 |
| `Receive G/L Account Lines` | Boolean |  | Ana hesap satırlarını teslim al | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |

## E-Doc. Purchase Line PO Match

Taslak alış satırı ile sipariş satırının eşleşmesi

> Tablo numarası 6114. SQL adı: `[ŞİRKET ADI$E-Doc_ Purchase Line PO Match$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Doc. Purchase Line SystemId`, `Purchase Line SystemId`, `Receipt Line SystemId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Doc. Purchase Line SystemId` | Guid |  | E-belge satırının SystemId değeri | 1 |
| `Purchase Line SystemId` | Guid |  | Satınalma satırının SystemId değeri | 2 |
| `Receipt Line SystemId` | Guid |  | Mal girişi satırının SystemId değeri | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Doc. Purchase Line SystemId` | [`E-Document Purchase Line`](#e-document-purchase-line) | SystemId ile eşleşir |
| `Purchase Line SystemId` | [`Purchase Line`](06-satinalma.md#purchase-line) | SystemId ile eşleşir |
| `Receipt Line SystemId` | [`Purch. Rcpt. Line`](06-satinalma.md#purch-rcpt-line) | SystemId ile eşleşir |

## E-Doc. Finalized PO Match

Kesinleşen e-belge ve sipariş eşleşmeleri

> Tablo numarası 6117. SQL adı: `[ŞİRKET ADI$E-Doc_ Finalized PO Match$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Doc. Purchase Line SystemId`, `Purchase Line SystemId`, `Receipt Line SystemId`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Doc. Purchase Line SystemId` | Guid |  | E-belge satırının SystemId değeri | 1 |
| `Purchase Line SystemId` | Guid |  | Satınalma satırının SystemId değeri | 2 |
| `Receipt Line SystemId` | Guid |  | Mal girişi satırının SystemId değeri | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Doc. Purchase Line SystemId` | [`E-Document Purchase Line`](#e-document-purchase-line) | SystemId ile eşleşir |
| `Purchase Line SystemId` | [`Purchase Line`](06-satinalma.md#purchase-line) | SystemId ile eşleşir |
| `Receipt Line SystemId` | [`Purch. Rcpt. Line`](06-satinalma.md#purch-rcpt-line) | SystemId ile eşleşir |

## E-Doc. Imported Line

Siparişle eşleştirilecek içe alınmış satırlar

> Tablo numarası 6165. SQL adı: `[ŞİRKET ADI$E-Doc_ Imported Line$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı) | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Unit Of Measure Code` | Code | 20 | Ölçü birimi kodu | 5 |
| `Quantity` | Decimal |  | Miktar | 6 |
| `Matched Quantity` | Decimal |  | Eşleşen miktar | 7 |
| `Fully Matched` | Boolean |  | Tamamı eşleşti | 8 |
| `Direct Unit Cost` | Decimal |  | Doğrudan birim maliyet (alış fiyatı) | 9 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 10 |
| `No.` | Code | 20 | Numara | 11 |
| `Converted to Internal Notation` | Boolean |  | Program birimlerine çevrildi | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |

## E-Doc. Order Match

E-belge satırı ile sipariş satırı eşleştirmesi

> Tablo numarası 6164. SQL adı: `[ŞİRKET ADI$E-Doc_ Order Match$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Document Order No.`, `Document Line No.`, `E-Document Entry No.`, `E-Document Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Document Order No.` | Code | 20 | Sipariş numarası | 1 |
| `Document Line No.` | Integer |  | Belge satır numarası | 2 |
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 3 |
| `E-Document Line No.` | Integer |  | E-belge satır numarası | 4 |
| `Quantity` | Integer |  | Miktar; kaldırılacak | 5 |
| `E-Document Direct Unit Cost` | Decimal |  | E-belgedeki birim fiyat | 6 |
| `PO Direct Unit Cost` | Decimal |  | Siparişteki birim fiyat | 7 |
| `Line Discount %` | Decimal |  | Satır iskontosu (%) | 8 |
| `Unit of Measure Code` | Code | 20 | Ölçü birimi kodu | 9 |
| `E-Document Description` | Text | 100 | E-belgedeki açıklama | 10 |
| `PO Description` | Text | 100 | Siparişteki açıklama | 11 |
| `Fully Matched` | Boolean |  | Tamamı eşleşti | 12 |
| `Precise Quantity` | Decimal |  | Yuvarlanmamış miktar | 13 |
| `Learn Matching Rule` | Boolean |  | Eşleşmeyi kural olarak öğren | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document Order No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir |
| `Document Line No.` | [`Purchase Line`](06-satinalma.md#purchase-line) | Line No. ile eşleşir; Document No. = Document Order No. |
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `E-Document Line No.` | [`E-Doc. Imported Line`](#e-doc-imported-line) | Line No. ile eşleşir; E-Document Entry No. = E-Document Entry No. |

## E-Document Sales Header

Gelen e-siparişten okunan taslak satış belgesi başlığı

> Tablo numarası 6153. SQL adı: `[ŞİRKET ADI$E-Document Sales Header$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 1 |
| `Buyer Company Name` | Text | 250 | Alıcı şirketin adı | 2 |
| `Buyer Company Id` | Text | 250 | Alıcı şirketin kimliği | 3 |
| `Buyer Order No.` | Text | 100 | Alıcının sipariş numarası | 4 |
| `Seller Sales Order No.` | Text | 100 | Satıcının satış siparişi numarası | 5 |
| `Document Date` | Date |  | Belge tarihi | 6 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 7 |
| `Note` | Text | 250 | Not | 8 |
| `Customer Reference` | Text | 100 | Müşteri referansı | 9 |
| `Seller Company Name` | Text | 250 | Satıcı şirketin adı | 10 |
| `Seller Address` | Text | 250 | Satıcının adresi | 11 |
| `Seller Address Recipient` | Text | 250 | Satıcı adresindeki kişi | 12 |
| `Buyer Address` | Text | 250 | Alıcının adresi | 13 |
| `Buyer Address Recipient` | Text | 250 | Alıcı adresindeki kişi | 14 |
| `Originator Company Name` | Text | 250 | Siparişi başlatan şirket | 15 |
| `Accounting Customer Name` | Text | 250 | Muhasebeleştirilen müşterinin adı | 16 |
| `Sub Total` | Decimal |  | Ara toplam | 17 |
| `Total Discount` | Decimal |  | Toplam iskonto | 18 |
| `Total VAT` | Decimal |  | Toplam KDV | 19 |
| `Total` | Decimal |  | Toplam | 20 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 21 |
| `Buyer VAT Id` | Text | 100 | Alıcının vergi numarası | 22 |
| `Seller VAT Id` | Text | 100 | Satıcının vergi numarası | 23 |
| `Buyer GLN` | Text | 13 | Alıcının GLN'i | 24 |
| `Seller GLN` | Text | 13 | Satıcının GLN'i | 25 |
| `Order Type Code` | Text | 10 | Sipariş türü kodu | 26 |
| `Buyer External Id` | Text | 250 | Alıcının dış kimliği | 27 |
| `Buyer Endpoint Id` | Text | 250 | Alıcının ağ (Peppol) adresi | 28 |
| `Buyer Endpoint Scheme Id` | Text | 10 | Alıcı ağ adresinin türü | 29 |
| `Seller Endpoint Id` | Text | 250 | Satıcının ağ (Peppol) adresi | 30 |
| `Seller Endpoint Scheme Id` | Text | 10 | Satıcı ağ adresinin türü | 31 |
| `[BC] Customer No.` | Code | 20 | Eşleşen müşteri kartı | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `[BC] Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |

## E-Document Sales Line

Gelen e-siparişten okunan taslak satış belgesi satırları

> Tablo numarası 6154. SQL adı: `[ŞİRKET ADI$E-Document Sales Line$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `External Line Id` | Text | 100 | Belgedeki satır kimliği | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Quantity` | Decimal |  | Miktar | 5 |
| `Unit of Measure` | Text | 50 | Ölçü birimi | 6 |
| `Unit Price` | Decimal |  | Birim satış fiyatı | 7 |
| `Line Extension Amount` | Decimal |  | Satır net tutarı | 8 |
| `Line Discount Amount` | Decimal |  | Satır iskontosu tutarı | 9 |
| `VAT Rate` | Decimal |  | KDV oranı | 10 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Buyer Item Id` | Text | 100 | Alıcının ürün kodu | 12 |
| `Seller Item Id` | Text | 100 | Satıcının ürün kodu | 13 |
| `Standard Item Id` | Text | 100 | Standart ürün kodu (GTIN) | 14 |
| `Requested Delivery Date` | Date |  | İstenen teslim tarihi | 15 |
| `[BC] Sales Line Type` | Enum |  | Oluşacak satış satırının türü (0 boş, 1 Ana hesap, 2 Stok, 3 Kaynak, 4 Duran varlık, 5 Ek maliyet, 10 Dağıtım hesabı, 8000 Abonelik) | 101 |
| `[BC] Sales Line No.` | Code | 20 | Oluşacak satış satırının stok veya hesap numarası | 102 |
| `[BC] Unit of Measure` | Code | 10 | Oluşacak satırın ölçü birimi | 103 |
| `[BC] Item Reference No.` | Code | 50 | Oluşacak satırın ürün referansı | 104 |
| `[BC] Variant Code` | Code | 10 | Oluşacak satırın varyantı | 105 |
| `[BC] Shortcut Dimension 1 Code` | Code | 20 | Oluşacak satırın 1. kısayol boyutu | 106 |
| `[BC] Shortcut Dimension 2 Code` | Code | 20 | Oluşacak satırın 2. kısayol boyutu | 107 |
| `[BC] Dimension Set ID` | Integer |  | Oluşacak satırın boyut kümesi | 108 |
| `Created Shipment Date` | Date |  | Oluşan sevk tarihi | 201 |
| `Created Planned Delivery Date` | Date |  | Oluşan planlanan teslim tarihi | 202 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `[BC] Sales Line No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; [BC] Sales Line Type = boş iken |
| `[BC] Sales Line No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; [BC] Sales Line Type = G/L Account iken |
| `[BC] Sales Line No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; [BC] Sales Line Type = Fixed Asset iken |
| `[BC] Sales Line No.` | [`Item Charge`](08-stok.md#item-charge) | No. ile eşleşir; [BC] Sales Line Type = Charge (Item) iken |
| `[BC] Sales Line No.` | [`Item`](08-stok.md#item) | No. ile eşleşir; [BC] Sales Line Type = Item iken |
| `[BC] Sales Line No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir; [BC] Sales Line Type = Resource iken |
| `[BC] Unit of Measure` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `[BC] Item Reference No.` | [`Item Reference`](08-stok.md#item-reference) | Reference No. ile eşleşir; Unit of Measure = [BC] Unit of Measure; Variant Code = [BC] Variant Code |
| `[BC] Variant Code` | [`Item Variant`](08-stok.md#item-variant) | Code ile eşleşir; Item No. = [BC] Sales Line No. |
| `[BC] Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `[BC] Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `[BC] Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | anahtarla eşleşir |

## E-Document Message

E-belgeyle ilgili gönderilen ve alınan yanıt iletileri

> Tablo numarası 6432. SQL adı: `[ŞİRKET ADI$E-Document Message$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 2 |
| `Message Type` | Enum |  | İleti türü (0 Bilinmiyor, 1 PEPPOL sipariş yanıtı) | 3 |
| `Direction` | Enum |  | Yön (0 Giden, 1 Gelen) | 4 |
| `Status` | Enum |  | Durum (0 Oluşturuldu, 1 Gönderildi, 2 Sırada, 3 Hata, 4 Alındı, 5 Yanıt bekliyor, 6 Yanıt hatası) | 5 |
| `Data Storage Entry No.` | Integer |  | İleti dosyasının veri kaydı numarası | 6 |
| `Created At` | DateTime |  | Oluşturma zamanı | 7 |
| `Response Type` | Enum |  | Yanıt türü (0 Yok, 1 Alındı, 2 Kabul edildi, 3 Reddedildi, 4 Koşullu kabul) | 8 |
| `Service` | Code | 20 | E-belge hizmeti kodu | 9 |
| `Last Attempt At` | DateTime |  | Son deneme zamanı | 10 |
| `Retry Count` | Integer |  | Deneme sayısı | 11 |
| `Last Error` | Text | 2048 | Son hata iletisi | 12 |
| `External Message ID` | Text | 250 | Dış ileti kimliği | 13 |
| `External Document ID` | Text | 250 | Dış belge kimliği | 14 |
| `Received At` | DateTime |  | Alınma zamanı | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `Data Storage Entry No.` | [`E-Doc. Data Storage`](#e-doc-data-storage) | Entry No. ile eşleşir |
| `Service` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |

## E-Doc. External Reference

E-belgenin dış sistemdeki referansları

> Tablo numarası 6434. SQL adı: `[ŞİRKET ADI$E-Doc_ External Reference$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Service` | Code | 20 | E-belge hizmeti kodu | 2 |
| `External Document ID` | Text | 250 | Dış belge kimliği | 3 |
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 4 |
| `Created At` | DateTime |  | Oluşturma zamanı | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |

## E-Doc. Payment Occurrence

E-belgenin ödeme olayları

> Tablo numarası 6433. SQL adı: `[ŞİRKET ADI$E-Doc_ Payment Occurrence$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 2 |
| `Type` | Enum |  | Tür (0 Uygulandı, 1 Ters kaydedildi) | 3 |
| `Source Occurrence ID` | Guid |  | Kaynak ödemenin kimliği | 4 |
| `Original Occurrence Entry No.` | Integer |  | İlk ödeme kaydının numarası | 5 |
| `Amount` | Decimal |  | Tutar | 6 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 7 |
| `Event Date` | Date |  | Olay tarihi | 8 |
| `Detailed Ledger Entry No.` | Integer |  | Ayrıntılı hareketin numarası | 9 |
| `Created At` | DateTime |  | Oluşturma zamanı | 10 |
| `Status` | Enum |  | Durum (0 Bekliyor, 1 İşlendi, 2 İşlem gerekiyor, 3 İşleniyor, 4 Yeniden denenecek) | 11 |
| `Last Attempt At` | DateTime |  | Son deneme zamanı | 12 |
| `Retry Count` | Integer |  | Deneme sayısı | 13 |
| `Last Error` | Text | 2048 | Son hata iletisi | 14 |
| `Next Attempt At` | DateTime |  | Sonraki deneme zamanı | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](#e-document) | Entry No ile eşleşir |
| `Original Occurrence Entry No.` | [`E-Doc. Payment Occurrence`](#e-doc-payment-occurrence) | Entry No. ile eşleşir |

## E-Document Notification

E-belge taslağında gösterilen bildirimler

> Tablo numarası 6126. SQL adı: `[ŞİRKET ADI$E-Document Notification$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `E-Document Entry No.`, `ID`, `User Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 1 |
| `ID` | Guid |  | Kimlik numarası | 2 |
| `User Id` | Code | 50 | Kullanıcı | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Satıcının adı tuttu, adresi tutmadı, 2 Ara toplam tutmuyor) | 4 |
| `Message` | Text | 1024 | İleti | 5 |
| `Dismissed` | Boolean |  | Kapatıldı (yok sayıldı) | 6 |

## Service Participant

E-belge hizmetinde müşteri ve satıcıların ağ kimlikleri

> Tablo numarası 6104. SQL adı: `[ŞİRKET ADI$Service Participant$e1d97edc-c239-46b4-8d84-6368bdf67c8b]` (E-Document Core uygulaması).

**Birincil anahtar:** `Service`, `Participant Type`, `Participant`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Service` | Code | 20 | E-belge hizmeti kodu | 1 |
| `Participant Type` | Enum |  | Katılımcı türü (0 Müşteri, 1 Satıcı, 2 Lokasyon, 3 Şirket) | 2 |
| `Participant` | Code | 20 | Katılımcı numarası | 3 |
| `Participant Identifier` | Text | 200 | Katılımcının ağ kimliği | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Service` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |
| `Participant` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Participant Type = Customer iken |
| `Participant` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Participant Type = Vendor iken |

## Continia Connection Setup

Continia e-belge bağlantısının ayarı

> Tablo numarası 6390. SQL adı: `[Continia Connection Setup$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `PK`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `PK` | Code | 10 | Birincil anahtar | 1 |
| `Client Id` | Guid |  | Uygulama (istemci) kimliği | 3 |
| `Client Secret` | Guid |  | İstemci gizli bilgisinin saklama anahtarı | 4 |
| `Local Client Identifier` | Code | 50 | İstemci kimliğinin saklama kimliği | 5 |
| `Access Token` | Guid |  | Erişim belirtecinin saklama anahtarı | 6 |
| `Token Timestamp` | DateTime |  | Belirtecin alındığı zaman | 7 |
| `Expires In (ms)` | Integer |  | Belirtecin geçerlilik süresi (milisaniye) | 8 |
| `Subscription Status` | Enum |  | Abonelik durumu (0 Abone değil, 1 Abonelik, 2 Abonelikten çıktı) | 9 |
| `No. Of Participations` | Integer |  | Katılım sayısı; FlowField, SQL'de yok, kaynağı Continia Participation | 10 |

## Continia Participation

Continia üzerinden e-belge ağına yapılan kayıtlar

> Tablo numarası 6391. SQL adı: `[ŞİRKET ADI$Continia Participation$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia uygulaması).

**Birincil anahtar:** `Network`, `Identifier Type Id`, `Identifier Value`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Network` | Enum |  | E-belge ağı (0 Peppol, 1 NemHandel) | 1 |
| `Identifier Type Id` | Guid |  | Kimlik türü | 2 |
| `Identifier Value` | Code | 50 | Kimlik değeri | 3 |
| `Company Name` | Text | 100 | Şirket adı | 10 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 11 |
| `Address` | Text | 100 | Adres | 12 |
| `Post Code` | Code | 20 | Posta kodu | 13 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 14 |
| `County` | Text | 30 | Bölge/eyalet | 15 |
| `Your Name` | Text | 100 | Kaydı yapan kişinin adı | 16 |
| `Contact Name` | Text | 100 | İlgili kişi adı | 17 |
| `Contact Phone No.` | Text | 30 | İlgili kişinin telefonu | 18 |
| `Contact Email` | Text | 80 | İlgili kişinin e-postası | 19 |
| `Publish in Registry` | Boolean |  | Ağ rehberinde yayımla | 20 |
| `Registration Status` | Enum |  | Kayıt durumu (0 Taslak, 1 Onay bekliyor, 2 Bağlı, 3 Reddedildi, 4 Kapalı) | 21 |
| `Signatory Name` | Text | 100 | İmza yetkilisinin adı | 22 |
| `Signatory Email` | Text | 80 | İmza yetkilisinin e-postası | 23 |
| `Id` | Guid |  | Kayıt kimliği (GUID) | 30 |
| `Created` | DateTime |  | Oluşturma zamanı | 31 |
| `Updated` | DateTime |  | Güncellenme zamanı | 32 |
| `Cdn Timestamp` | Text | 250 | Continia tarafındaki zaman damgası | 33 |
| `Published in Registry` | Boolean |  | Ağ rehberinde yayımlandı | 34 |
| `Identifier Scheme Id` | Text | 50 | Kimlik düzeni; FlowField, SQL'de yok, kaynağı Continia Network Identifier | 40 |
| `Partner Id` | Code | 20 | İş ortağı kimliği | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Identifier Type Id` | [`Continia Network Identifier`](#continia-network-identifier) | Id ile eşleşir; Network = Network |

## Continia Activated Net. Prof.

Continia kaydında açılan belge profilleri

> Tablo numarası 6392. SQL adı: `[ŞİRKET ADI$Continia Activated Net_ Prof_$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia uygulaması).

**Birincil anahtar:** `Network`, `Identifier Type Id`, `Identifier Value`, `Network Profile Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Network` | Enum |  | E-belge ağı (0 Peppol, 1 NemHandel) | 1 |
| `Identifier Type Id` | Guid |  | Kimlik türü | 2 |
| `Identifier Value` | Code | 50 | Kimlik değeri | 3 |
| `Network Profile Id` | Guid |  | Ağ profili kimliği | 4 |
| `Profile Direction` | Enum |  | Profilin yönü (0 Çıkış, 1 Giriş, 2 İkisi) | 5 |
| `Id` | Guid |  | Kayıt kimliği (GUID) | 6 |
| `Created` | DateTime |  | Oluşturma zamanı | 7 |
| `Updated` | DateTime |  | Güncellenme zamanı | 8 |
| `Disabled` | DateTime |  | Kapatılma zamanı | 9 |
| `Network Profile Description` | Text | 250 | Ağ profili açıklaması; FlowField, SQL'de yok, kaynağı Continia Network Profile | 10 |
| `E-Document Service Code` | Code | 20 | E-belge hizmeti kodu | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Identifier Type Id` | [`Continia Network Identifier`](#continia-network-identifier) | Id ile eşleşir; Network = Network |
| `Network Profile Id` | [`Continia Network Profile`](#continia-network-profile) | Id ile eşleşir; Network = Network |
| `E-Document Service Code` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |

## Continia Network Profile

Continia'nın desteklediği belge profilleri

> Tablo numarası 6394. SQL adı: `[ŞİRKET ADI$Continia Network Profile$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Guid |  | Kayıt kimliği (GUID) | 1 |
| `Network` | Enum |  | E-belge ağı (0 Peppol, 1 NemHandel) | 2 |
| `Process Identifier` | Text | 250 | Süreç tanımlayıcısı | 3 |
| `Document Identifier` | Text | 250 | Belge tanımlayıcısı | 4 |
| `Description` | Text | 250 | Açıklama | 5 |
| `Customization Id` | Text | 250 | Özelleştirme tanımlayıcısı | 6 |
| `Enabled` | Boolean |  | Etkin | 10 |
| `Mandatory` | Boolean |  | Zorunlu | 13 |
| `Mandatory for Country` | Code | 50 | Zorunlu olduğu ülkeler | 14 |

## Continia Network Identifier

Continia'nın desteklediği kimlik türleri

> Tablo numarası 6393. SQL adı: `[ŞİRKET ADI$Continia Network Identifier$31ef535a-1182-4354-98e8-e0e66a587055]` (E-Document Connector - Continia uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Guid |  | Kayıt kimliği (GUID) | 1 |
| `Network` | Enum |  | E-belge ağı (0 Peppol, 1 NemHandel) | 2 |
| `Identifier Type Id` | Text | 4 | Kimlik türü | 3 |
| `Description` | Text | 250 | Açıklama | 4 |
| `Scheme Id` | Text | 50 | Kimlik düzeni kodu | 5 |
| `Default` | Boolean |  | Varsayılan | 10 |
| `Default in Country` | Code | 10 | Varsayılan olduğu ülkeler | 11 |
| `VAT in Country` | Code | 10 | Vergi numarası sayıldığı ülkeler | 12 |
| `ICD Code` | Boolean |  | ICD kodu mu | 13 |
| `Validation Rule` | Text | 50 | Doğrulama kuralı | 14 |
| `Enabled` | Boolean |  | Etkin | 21 |

## E-Doc. Ext. Connection Setup

Pagero e-belge bağlantısının ayarı

> Tablo numarası 6361. SQL adı: `[ŞİRKET ADI$E-Doc_ Ext_ Connection Setup$d852a468-263e-49e5-bfda-f09e33342b89]` (E-Document Connector - Pagero uygulaması).

**Birincil anahtar:** `PK`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `PK` | Code | 10 | Birincil anahtar | 1 |
| `OAuth Feature GUID` | Guid |  | OAuth özelliğinin GUID değeri | 3 |
| `Authentication URL` | Text | 250 | Kimlik doğrulama adresi | 4 |
| `FileAPI URL` | Text | 250 | Dosya API adresi | 5 |
| `Fileparts URL` | Text | 250 | Dosya parçaları API adresi | 6 |
| `DocumentAPI URL` | Text | 250 | Belge API adresi | 7 |
| `Redirect URL` | Text | 250 | Yönlendirme adresi | 8 |
| `Company Id` | Text | 100 | Şirket kimliği | 9 |
| `Client ID` | Guid |  | İstemci kimliğinin saklama anahtarı | 10 |
| `Client Secret` | Guid |  | İstemci gizli bilgisinin saklama anahtarı | 11 |
| `Send Mode` | Enum |  | Gönderim ortamı (0 Üretim, 1 Deneme, 2 Sertifikasyon) | 12 |
| `E-Document Service` | Code | 20 | E-belge hizmeti | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Service` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |

## SignUp Connection Setup

SignUp e-belge bağlantısının ayarı

> Tablo numarası 6440. SQL adı: `[SignUp Connection Setup$b56171bd-9a8e-47ad-a527-99f476d5af83]` (E-Document Connector - SignUp uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Authentication URL` | Text | 2048 | Kimlik doğrulama adresi | 2 |
| `Client ID` | Guid |  | İstemci kimliğinin saklama anahtarı | 3 |
| `Client Secret` | Guid |  | İstemci gizli bilgisinin saklama anahtarı | 4 |
| `Environment Type` | Enum |  | Ortam türü (0 Üretim, 1 Deneme) | 5 |
| `Service URL` | Text | 2048 | Hizmet adresi | 6 |
| `Marketplace App ID` | Guid |  | Marketplace uygulama kimliğinin saklama kimliği | 7 |
| `Marketplace Secret` | Guid |  | Marketplace gizli bilgisinin saklama kimliği | 8 |
| `Marketplace Tenant` | Guid |  | Marketplace kiracısının saklama kimliği | 9 |
| `Marketplace URL` | Text | 2048 | Marketplace adresi | 10 |
| `Client Tenant` | Guid |  | İstemci kiracısının saklama kimliği | 11 |

## SignUp Metadata Profile

SignUp belge profilleri

> Tablo numarası 6441. SQL adı: `[ŞİRKET ADI$SignUp Metadata Profile$b56171bd-9a8e-47ad-a527-99f476d5af83]` (E-Document Connector - SignUp uygulaması).

**Birincil anahtar:** `Profile ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Profile ID` | Integer |  | Profil kimliği | 1 |
| `Profile Name` | Text | 250 | Profil adı | 2 |
| `Process Identifier Scheme` | Text | 250 | Süreç tanımlayıcısının düzeni | 3 |
| `Process Identifier Value` | Text | 2048 | Süreç tanımlayıcısının değeri | 4 |
| `Document Identifier Scheme` | Text | 250 | Belge tanımlayıcısının düzeni | 5 |
| `Document Identifier Value` | Text | 2048 | Belge tanımlayıcısının değeri | 6 |

## Logiq Connection Setup

Logiq e-belge bağlantısının ayarı

> Tablo numarası 6430. SQL adı: `[ŞİRKET ADI$Logiq Connection Setup$f4a198ad-cd8c-44bb-aff1-814e0e28ab79]` (E-Document Connector - Logiq uygulaması).

**Birincil anahtar:** `PK`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `PK` | Code | 20 | Birincil anahtar | 1 |
| `Authentication URL` | Text | 100 | Kimlik doğrulama adresi | 21 |
| `Base URL` | Text | 100 | Hizmetin ana adresi | 22 |
| `File List Endpoint` | Text | 100 | Dosya listesi uç noktası | 25 |
| `Environment` | Enum |  | Ortam (0 Pilot, 1 Üretim) | 26 |
| `Client ID` | Text | 100 | İstemci kimliği | 31 |

## Logiq Connection User Setup

Logiq bağlantısının kullanıcı ayarları

> Tablo numarası 6431. SQL adı: `[ŞİRKET ADI$Logiq Connection User Setup$f4a198ad-cd8c-44bb-aff1-814e0e28ab79]` (E-Document Connector - Logiq uygulaması).

**Birincil anahtar:** `User ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Code | 50 | Kullanıcı | 1 |
| `Username` | Text | 100 | Kullanıcı adı | 21 |
| `Password - Key` | Guid |  | Parolanın saklama kimliği | 22 |
| `Access Token - Key` | Guid |  | Erişim belirtecinin saklama kimliği | 23 |
| `Access Token Expiration` | DateTime |  | Erişim belirtecinin bitişi | 24 |
| `Refresh Token - Key` | Guid |  | Yenileme belirtecinin saklama kimliği | 25 |
| `Refresh Token Expiration` | DateTime |  | Yenileme belirtecinin bitişi | 26 |
| `API Engine` | Enum |  | API altyapısı (0 boş, 1 1. motor, 2 3. motor) | 31 |
| `Document Transfer Endpoint` | Text | 100 | Belge gönderme uç noktası | 32 |
| `Document Status Endpoint` | Text | 100 | Belge durumu uç noktası | 33 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## B2Brouter Setup

B2Brouter e-belge bağlantısının ayarı

> Tablo numarası 6490. SQL adı: `[ŞİRKET ADI$B2Brouter Setup$b4305a63-f987-425b-8520-ca9ccf7b22b6]` (E-Document Connector - B2Brouter uygulaması).

**Birincil anahtar:** `PK`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `PK` | Code | 20 | Birincil anahtar | 1 |
| `Production Project` | Text | 1024 | Canlı proje kimliği | 2 |
| `Sandbox Project` | Text | 1024 | Deneme proje kimliği | 3 |
| `Sandbox Mode` | Boolean |  | Deneme ortamını kullan | 4 |

## ForNAV Peppol Setup

ForNAV Peppol bağlantısının ayarı

> Tablo numarası 6414. SQL adı: `[ŞİRKET ADI$ForNAV Peppol Setup$0addc017-80c4-40ad-bac6-5852f4fc4c55]` (E-Document Connector - FORNAV uygulaması).

**Birincil anahtar:** `PK`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `PK` | Guid |  | Birincil anahtar | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Phone No.` | Text | 30 | Telefon | 7 |
| `TermsAccepted` | Boolean |  | Koşullar kabul edildi | 8 |
| `Authorized` | Boolean |  | Yetkilendirildi | 9 |
| `Client Id` | Text | 100 | Uygulama (istemci) kimliği | 10 |
| `Oauth Setup Request Sent` | Date |  | OAuth kurulum isteğinin gönderildiği tarih | 17 |
| `E-Mail` | Text | 80 | E-posta | 34 |
| `Home Page` | Text | 255 | Web sitesi | 35 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 36 |
| `Add contact information` | Boolean |  | İletişim bilgisini ekle | 50 |
| `Contact Person` | Text | 50 | İlgili kişi | 51 |
| `E-Document Service` | Code | 20 | E-belge hizmeti | 80 |
| `Document Sending Profile` | Code | 20 | Belge gönderme profili | 81 |
| `Status` | Option |  | Durum (0 Yayımlanmadı, 1 Yayımlandı, 2 Başka şirket veya kurulumda yayımlandı, 3 Çevrimdışı, 4 Lisanssız, 5 Başka erişim noktasında yayımlandı, 6 ForNAV onayı bekliyor, 7 Başka Entra kiracısıyla yayımlandı) | 102 |
| `Demo Company` | Boolean |  | Tanıtım (demo) şirketi | 103 |
| `Test` | Boolean |  | Deneme ortamı | 999 |
| `Identification Code` | Code | 10 | Kimlik türü kodu | 1000 |
| `Identification Value` | Text | 50 | Kimlik değeri | 1001 |
| `Address` | Text | 500 | Adres | 1003 |
| `Language` | Text | 2 | Dil | 1004 |
| `PublishMsg` | Blob |  | Yayımlama iletisi | 1100 |
| `SetupNotification` | Blob |  | Kurulum bildirimi | 1101 |
| `SetupNotificationUrl` | Text | 50 | Kurulum bildiriminin bağlantısı | 1102 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `E-Document Service` | [`E-Document Service`](#e-document-service) | Code ile eşleşir |
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Code ile eşleşir |

## ForNAV Incoming E-Document

ForNAV üzerinden gelen e-belgeler

> Tablo numarası 6415. SQL adı: `[ŞİRKET ADI$ForNAV Incoming E-Document$0addc017-80c4-40ad-bac6-5852f4fc4c55]` (E-Document Connector - FORNAV uygulaması).

**Birincil anahtar:** `ID`, `DocType`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Text | 80 | Kimlik numarası | 1 |
| `DocNo` | Text | 20 | Belge numarası | 6 |
| `DocType` | Option |  | Belge türü (0 boş, 1 Uygulama yanıtı, 2 Alacak dekontu, 3 Kanıt) | 2 |
| `DocCode` | Integer |  | Belge kodu | 3 |
| `Doc` | Blob |  | Belge içeriği | 4 |
| `Status` | Enum |  | Durum | 5 |
| `EDocumentType` | Enum |  | E-belge türü | 11 |
| `Message` | Blob |  | İleti | 7 |
| `SchemeID` | Text | 4 | Kimlik düzeni | 8 |
| `EndpointID` | Text | 20 | Ağ adresi | 9 |
| `HTML Preview` | Blob |  | HTML önizlemesi | 10 |

## Connection Setup

Avalara e-belge bağlantısının ayarı

> Tablo numarası 6372. SQL adı: `[ŞİRKET ADI$Connection Setup$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4]` (E-Document Connector - Avalara uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Code | 10 | Kayıt kimliği | 1 |
| `Client Id - Key` | Guid |  | İstemci kimliğinin saklama kimliği | 2 |
| `Client Secret - Key` | Guid |  | İstemci gizli bilgisinin saklama kimliği | 3 |
| `Authentication URL` | Text | 250 | Kimlik doğrulama adresi | 4 |
| `API URL` | Text | 250 | API adresi | 5 |
| `Sandbox Authentication URL` | Text | 250 | Deneme ortamı kimlik doğrulama adresi | 6 |
| `Sandbox API URL` | Text | 250 | Deneme ortamı API adresi | 7 |
| `Token - Key` | Guid |  | Belirtecin saklama kimliği | 8 |
| `Token Expiry` | DateTime |  | Belirtecin bitiş zamanı | 9 |
| `Company Id` | Text | 250 | Şirket kimliği | 10 |
| `Company Name` | Text | 250 | Şirket adı | 11 |
| `Avalara Send Mode` | Enum |  | Gönderim ortamı (0 Üretim, 1 Deneme, 2 Sertifikasyon) | 12 |
| `Send Mode` | Enum |  | Gönderim ortamı (0 Üretim, 1 Deneme, 2 Sertifikasyon); kaldırılacak | 13 |

## Activation Header

Avalara e-fatura etkinleştirmeleri

> Tablo numarası 6376. SQL adı: `[ŞİRKET ADI$Activation Header$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4]` (E-Document Connector - Avalara uygulaması).

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `Registration Type` | Text | 50 | Kayıt türü | 2 |
| `Jurisdiction` | Text | 50 | Vergi idaresi | 3 |
| `Scheme Id` | Text | 30 | Kimlik düzeni kodu | 4 |
| `Identifier` | Text | 100 | Tanımlayıcı | 5 |
| `Full Authority Value` | Text | 250 | Vergi idaresindeki tam kimlik | 6 |
| `Status Code` | Text | 50 | Durum kodu | 7 |
| `Status Message` | Text | 2048 | Durum iletisi | 8 |
| `Company Id` | Text | 100 | Şirket kimliği (hizmetteki) | 9 |
| `Company Name` | Text | 100 | Şirket adı | 10 |
| `Company Location` | Text | 250 | Şirketin konumu | 11 |
| `Last Modified` | DateTime |  | Son değişiklik zamanı | 12 |
| `Meta Location` | Text | 250 | Üst veri konumu | 13 |
| `Is Active ID` | Boolean |  | Etkin kayıt | 14 |

## Activation Mandate

Avalara etkinleştirmesinin ülke zorunlulukları

> Tablo numarası 6377. SQL adı: `[ŞİRKET ADI$Activation Mandate$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4]` (E-Document Connector - Avalara uygulaması).

**Birincil anahtar:** `Activation ID`, `Country Mandate`, `Mandate Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Activation ID` | Guid |  | Etkinleştirme kimliği | 1 |
| `Country Mandate` | Code | 40 | Ülke zorunluluğu kodu | 2 |
| `Country Code` | Code | 10 | Ülke kodu | 3 |
| `Mandate Type` | Code | 10 | Zorunluluk türü (B2B, B2G) | 4 |
| `Activated` | Boolean |  | Etkinleştirildi | 5 |
| `Company Id` | Text | 100 | Şirket kimliği (hizmetteki) | 6 |
| `Blocked` | Boolean |  | Bloke | 7 |
| `Invoice Available Media Type` | Text | 256 | Alınabilecek fatura dosya türü | 8 |
| `Input Data Formats` | Text | 512 | Kabul edilen veri biçimleri | 9 |

## OneDrive Setup

E-belgeyi OneDrive'dan alma ayarı

> Tablo numarası 6381. SQL adı: `[ŞİRKET ADI$OneDrive Setup$ec6b3b0e-f983-408b-8476-bafb4368ecbc]` (E-Document Connector - Microsoft 365 uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Enabled` | Boolean |  | Etkin | 2 |
| `Documents Folder` | Text | 2048 | Belge klasörü bağlantısı | 3 |
| `Imp. Documents Folder` | Text | 2048 | İşlenen belgelerin klasörü | 4 |
| `SiteId` | Text | 2048 | SharePoint site kimliği | 5 |
| `Imp. Documents Folder Id` | Text | 2048 | İşlenen belgeler klasörünün kimliği | 6 |
| `Documents Folder Name` | Text | 2048 | Belge klasörünün adı | 7 |
| `Drive Id` | Text | 2048 | Sürücü kimliği | 8 |

## Outlook Setup

E-belgeyi Outlook posta kutusundan alma ayarı

> Tablo numarası 6383. SQL adı: `[ŞİRKET ADI$Outlook Setup$ec6b3b0e-f983-408b-8476-bafb4368ecbc]` (E-Document Connector - Microsoft 365 uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Enabled` | Boolean |  | Etkin | 2 |
| `Email Account ID` | Guid |  | E-posta hesabı kimliği | 3 |
| `Email Connector` | Enum |  | E-posta bağlayıcısı | 4 |
| `Consent Received` | Boolean |  | Onay verildi | 5 |
| `Outlook Category Id` | Text | 2048 | Outlook kategori kimliği; kaldırılacak | 6 |
| `Enabled At` | DateTime |  | Açıldığı zaman | 16 |
| `Last Sync At` | DateTime |  | Son eşitleme zamanı | 18 |
| `Email Folder` | Text | 2048 | E-posta klasörü | 19 |
| `Email Folder Id` | Text | 2048 | E-posta klasörü kimliği | 20 |

## Sharepoint Setup

E-belgeyi SharePoint'ten alma ayarı

> Tablo numarası 6382. SQL adı: `[ŞİRKET ADI$Sharepoint Setup$ec6b3b0e-f983-408b-8476-bafb4368ecbc]` (E-Document Connector - Microsoft 365 uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Enabled` | Boolean |  | Etkin | 2 |
| `Documents Folder` | Text | 2048 | Belge klasörü bağlantısı | 3 |
| `Imp. Documents Folder` | Text | 2048 | İşlenen belgelerin klasörü | 4 |
| `SiteId` | Text | 2048 | SharePoint site kimliği | 5 |
| `Imp. Documents Folder Id` | Text | 2048 | İşlenen belgeler klasörünün kimliği | 6 |
| `Documents Folder Name` | Text | 2048 | Belge klasörünün adı | 7 |
| `Drive Id` | Text | 2048 | Sürücü kimliği | 8 |
