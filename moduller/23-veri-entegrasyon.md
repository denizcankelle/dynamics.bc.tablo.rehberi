# Veri Aktarımı ve Entegrasyon Modülü

[← Ana sayfa](../README.md) · 61 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Config. Package`](#config-package) | Yapılandırma paketleri (RapidStart, veri aktarma) | 14 |
| [`Config. Package Table`](#config-package-table) | Yapılandırma paketinin tabloları | 30 |
| [`Config. Package Field`](#config-package-field) | Yapılandırma paketinin alanları | 17 |
| [`Config. Package Record`](#config-package-record) | Yapılandırma paketindeki kayıtlar | 5 |
| [`Config. Package Data`](#config-package-data) | Yapılandırma paketindeki alan değerleri | 7 |
| [`Config. Package Error`](#config-package-error) | Yapılandırma paketinin hataları | 10 |
| [`Config. Package Filter`](#config-package-filter) | Yapılandırma paketinin tablo süzgeçleri | 7 |
| [`Config. Line`](#config-line) | Yapılandırma çalışma sayfası satırları | 27 |
| [`Config. Table Processing Rule`](#config-table-processing-rule) | Paket kayıtlarına uygulanan işleme kuralları | 5 |
| [`Config. Related Table`](#config-related-table) | Yapılandırma satırının ilişkili tabloları | 5 |
| [`Config. Related Field`](#config-related-field) | Yapılandırma satırının ilişkili alanları | 6 |
| [`Config. Field Map`](#config-field-map) | Paket alanında eski değerin yeni değere dönüşümü | 7 |
| [`Config. Selection`](#config-selection) | Pakete eklenecek yapılandırma satırları | 7 |
| [`Config. Questionnaire`](#config-questionnaire) | Yapılandırma anketleri | 2 |
| [`Config. Question Area`](#config-question-area) | Yapılandırma anketinin soru alanları | 7 |
| [`Config. Question`](#config-question) | Yapılandırma anketinin soru ve yanıtları | 12 |
| [`Config. Template Header`](#config-template-header) | Veri şablonu başlıkları | 8 |
| [`Config. Template Line`](#config-template-line) | Veri şablonu satırları | 16 |
| [`Config. Tmpl. Selection Rules`](#config-tmpl-selection-rules) | Hangi durumda hangi veri şablonunun kullanılacağı | 6 |
| [`Data Exch. Def`](#data-exch-def) | Veri alışverişi tanımları (banka dosyası, e-belge) | 17 |
| [`Data Exchange Type`](#data-exchange-type) | Gelen belge için veri alışverişi türleri | 4 |
| [`Data Exch. Line Def`](#data-exch-line-def) | Veri alışverişi dosyasının satır türleri | 8 |
| [`Data Exch. Column Def`](#data-exch-column-def) | Dosya sütunlarının tanımı | 19 |
| [`Data Exch. Mapping`](#data-exch-mapping) | Dosya satırının yazılacağı tablo | 12 |
| [`Data Exch. Field Mapping`](#data-exch-field-mapping) | Dosya sütunu ile tablo alanı eşlemesi | 16 |
| [`Data Exch. Field Grouping`](#data-exch-field-grouping) | Dosya aktarmada satırları gruplayan alanlar | 4 |
| [`Data Exch. Table Filter`](#data-exch-table-filter) | Veri alışverişinde kullanılan tablo süzgeçleri | 3 |
| [`Data Exch.`](#data-exch) | Çalıştırılan veri alışverişleri | 8 |
| [`Data Exch. Field`](#data-exch-field) | Okunan dosyanın alan değerleri | 9 |
| [`Intermediate Data Import`](#intermediate-data-import) | Gelen belgenin ara tablodaki değerleri | 9 |
| [`Transformation Rule`](#transformation-rule) | Aktarmada değer dönüştürme kuralları | 23 |
| [`XML Schema`](#xml-schema) | İçe alınan XML şemaları | 7 |
| [`XML Schema Element`](#xml-schema-element) | XML şemasının öğeleri | 16 |
| [`XML Schema Restriction`](#xml-schema-restriction) | XML şeması öğesinin izin verilen değerleri | 6 |
| [`Referenced XML Schema`](#referenced-xml-schema) | XML şemasının başvurduğu şemalar | 3 |
| [`Data Migration Setup`](#data-migration-setup) | Veri aktarımında kullanılan varsayılan şablonlar | 8 |
| [`Data Migration Status`](#data-migration-status) | Veri aktarımının tablo bazında ilerlemesi | 9 |
| [`Data Migration Error`](#data-migration-error) | Veri aktarımının hataları | 11 |
| [`CDS Connection Setup`](#cds-connection-setup) | Dataverse bağlantı kurulumu (tek satır) | 24 |
| [`CRM Connection Setup`](#crm-connection-setup) | Dynamics 365 Sales bağlantı kurulumu (tek satır) | 28 |
| [`Integration Table Mapping`](#integration-table-mapping) | Dataverse/CRM tablo eşlemeleri | 42 |
| [`Integration Field Mapping`](#integration-field-mapping) | Dataverse/CRM alan eşlemeleri | 19 |
| [`Integration Synch. Job`](#integration-synch-job) | Eşitleme işlerinin sonuçları | 16 |
| [`Integration Synch. Job Errors`](#integration-synch-job-errors) | Eşitleme hataları | 8 |
| [`CRM Integration Record`](#crm-integration-record) | Business Central kaydı ile Dataverse kaydının bağı | 14 |
| [`CRM Option Mapping`](#crm-option-mapping) | Business Central kodu ile Dataverse seçenek değerinin eşlemesi | 12 |
| [`CRM Full Synch. Review Line`](#crm-full-synch-review-line) | İlk tam eşitlemenin tablo bazında durumu | 12 |
| [`CRM Synch Status`](#crm-synch-status) | Dynamics 365 Sales eşitlemesinin son durumu | 5 |
| [`CDS Coupled Business Unit`](#cds-coupled-business-unit) | Şirketin eşlendiği Dataverse iş birimi | 2 |
| [`Table Config Template`](#table-config-template) | Eşitlemede bu tarafta kullanılacak şablonlar | 7 |
| [`Int. Table Config Template`](#int-table-config-template) | Eşitlemede karşı tarafta kullanılacak şablonlar | 7 |
| [`Man. Integration Table Mapping`](#man-integration-table-mapping) | Elle tanımlanan tablo eşlemeleri | 9 |
| [`Man. Int. Field Mapping`](#man-int-field-mapping) | Elle tanımlanan alan eşlemeleri | 11 |
| [`Power BI Context Settings`](#power-bi-context-settings) | Sayfada kullanıcının seçtiği Power BI öğesi | 5 |
| [`Power BI Displayed Element`](#power-bi-displayed-element) | Sayfada gösterilebilen Power BI rapor ve panoları | 11 |
| [`Power BI Report Uploads`](#power-bi-report-uploads) | Hazır Power BI raporlarının yüklenme durumu | 9 |
| [`Power BI Deployment`](#power-bi-deployment) | Power BI'a yüklenen hazır raporlar | 10 |
| [`Power BI Customer Reports`](#power-bi-customer-reports) | Şirketin eklediği Power BI rapor dosyaları | 4 |
| [`Tenant Web Service OData`](#tenant-web-service-odata) | Web servisinin OData seçim ve süzgeç ifadeleri | 4 |
| [`Tenant Web Service Columns`](#tenant-web-service-columns) | Web servisinde yayımlanan sütunlar | 8 |
| [`Tenant Web Service Filter`](#tenant-web-service-filter) | Web servisinin süzgeçleri | 4 |

## Config. Package

Yapılandırma paketleri (RapidStart, veri aktarma)

> Tablo numarası 8623. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Package$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Package]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Package Name` | Text | 50 | Paket adı | 2 |
| `Language ID` | Integer |  | Dil numarası (Windows LCID; Türkçe 1055) | 4 |
| `No. of Tables` | Integer |  | Tablo sayısı; FlowField, SQL'de yok, kaynağı Config. Package Table | 5 |
| `Product Version` | Text | 248 | Ürün sürümü | 6 |
| `Exclude Config. Tables` | Boolean |  | Yapılandırma tablolarını dışla | 11 |
| `Processing Order` | Integer |  | İşleme sırası | 12 |
| `No. of Records` | Integer |  | Kayıt sayısı; FlowField, SQL'de yok, kaynağı Config. Package Record | 13 |
| `No. of Errors` | Integer |  | Hata sayısı; FlowField, SQL'de yok, kaynağı Config. Package Error | 16 |
| `Import Status` | Option |  | İçe aktarma durumu (0 Hayır, 1 Zamanlandı, 2 Sürüyor, 3 Tamamlandı, 4 Hata) | 17 |
| `Apply Status` | Option |  | Uygulama durumu (0 Hayır, 1 Zamanlandı, 2 Sürüyor, 3 Tamamlandı, 4 Hata) | 18 |
| `Min. Count For Async Import` | Integer |  | Arka planda içe almak için en az kayıt sayısı | 19 |
| `Import Error` | Text | 2048 | İçe aktarma hatası | 20 |
| `Apply Error` | Text | 2048 | Uygulama hatası | 21 |

## Config. Package Table

Yapılandırma paketinin tabloları

> Tablo numarası 8613. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Package Table$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Package Table]`.

**Birincil anahtar:** `Package Code`, `Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Table Name` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 3 |
| `No. of Package Records` | Integer |  | Paketteki kayıt sayısı; FlowField, SQL'de yok, kaynağı Config. Package Record | 4 |
| `No. of Package Errors` | Integer |  | Paketteki hata sayısı; FlowField, SQL'de yok, kaynağı Config. Package Error | 5 |
| `Imported Date and Time` | DateTime |  | İçe aktarma zamanı | 7 |
| `Exported Date and Time` | DateTime |  | Dışa aktarma zamanı | 8 |
| `Comments` | Text | 250 | Yorumlar | 9 |
| `Created Date and Time` | DateTime |  | Oluşturma zamanı | 10 |
| `Company Filter (Source Table)` | Text | 30 | Kaynak tablo için şirket süzgeci; FlowFilter, SQL'de yok | 11 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 12 |
| `Data Template` | Code | 10 | Veri şablonu | 13 |
| `Package Processing Order` | Integer |  | Paketin işleme sırası | 14 |
| `Page ID` | Integer |  | Sayfa numarası | 15 |
| `Processing Order` | Integer |  | İşleme sırası | 16 |
| `No. of Fields Included` | Integer |  | Dahil edilen alan sayısı; FlowField, SQL'de yok, kaynağı Config. Package Field | 17 |
| `No. of Fields Available` | Integer |  | Kullanılabilir alan sayısı; FlowField, SQL'de yok, kaynağı Config. Package Field | 18 |
| `No. of Fields to Validate` | Integer |  | Doğrulanacak alan sayısı; FlowField, SQL'de yok, kaynağı Config. Package Field | 19 |
| `Package Caption` | Text | 50 | Paket alanının başlığı; FlowField, SQL'de yok, kaynağı Config. Package | 20 |
| `Imported by User ID` | Code | 50 | İçe aktaran kullanıcı | 21 |
| `Created by User ID` | Code | 50 | Oluşturan kullanıcı | 22 |
| `Dimensions as Columns` | Boolean |  | Boyutlar sütun olarak | 24 |
| `Filtered` | Boolean |  | Süzgeç var; FlowField, SQL'de yok, kaynağı Config. Package Filter | 25 |
| `Skip Table Triggers` | Boolean |  | Tablo tetikleyicilerini atla | 26 |
| `Delete Recs Before Processing` | Boolean |  | İşlemeden önce kayıtları sil | 27 |
| `Processing Report ID` | Integer |  | İşleme raporu numarası | 28 |
| `Parent Table ID` | Integer |  | Üst tablo numarası | 29 |
| `Validated` | Boolean |  | Doğrulandı | 30 |
| `Delayed Insert` | Boolean |  | Gecikmeli ekleme | 31 |
| `Cross-Column Filter` | Boolean |  | Sütunlar arası süzgeç uygula süzgeci | 32 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |
| `Data Template` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir |
| `Imported by User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Created by User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Parent Table ID` | [`Config. Package Table`](#config-package-table) | Table ID ile eşleşir; Package Code = Package Code |

## Config. Package Field

Yapılandırma paketinin alanları

> Tablo numarası 8616. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Package Field$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Package Field]`.

**Birincil anahtar:** `Package Code`, `Table ID`, `Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Field ID` | Integer |  | Alan numarası | 3 |
| `Field Name` | Text | 30 | Alan adı | 4 |
| `Field Caption` | Text | 250 | Alan adı | 5 |
| `Validate Field` | Boolean |  | Alanı doğrula | 6 |
| `Include Field` | Boolean |  | Alanı dahil et | 7 |
| `Localize Field` | Boolean |  | Alanı yerelleştir | 8 |
| `Relation Table ID` | Integer |  | İlişkili tablo numarası | 9 |
| `Relation Table Caption` | Text | 250 | İlişkili tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 10 |
| `Dimension` | Boolean |  | Boyut | 11 |
| `Primary Key` | Boolean |  | Birincil anahtar alanı mı | 12 |
| `Processing Order` | Integer |  | İşleme sırası | 13 |
| `Create Missing Codes` | Boolean |  | Eksik kodları oluştur | 14 |
| `Mapping Exists` | Boolean |  | Eşleme var; FlowField, SQL'de yok, kaynağı Config. Field Map | 15 |
| `AutoIncrement` | Boolean |  | Kendiliğinden artan alan | 16 |
| `XML Field Name` | Text | 30 | XML alan adı | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |

## Config. Package Record

Yapılandırma paketindeki kayıtlar

> Tablo numarası 8614. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Package Record$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Package Record]`.

**Birincil anahtar:** `Package Code`, `Table ID`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `No.` | Integer |  | Numara | 3 |
| `Invalid` | Boolean |  | Geçersiz | 4 |
| `Parent Record No.` | Integer |  | Üst kaydın numarası | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |

## Config. Package Data

Yapılandırma paketindeki alan değerleri

> Tablo numarası 8615. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Package Data$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Package Data]`.

**Birincil anahtar:** `Package Code`, `Table ID`, `No.`, `Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `No.` | Integer |  | Numara | 3 |
| `Field ID` | Integer |  | Alan numarası | 4 |
| `Value` | Text | 2048 | Değer | 5 |
| `Invalid` | Boolean |  | Geçersiz | 6 |
| `BLOB Value` | Blob |  | Uzun değer (BLOB) | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |
| `No.` | [`Config. Package Record`](#config-package-record) | No. ile eşleşir; Package Code = Package Code; Table ID = Table ID |
| `Field ID` | [`Config. Package Field`](#config-package-field) | Field ID ile eşleşir; Package Code = Package Code; Table ID = Table ID |

## Config. Package Error

Yapılandırma paketinin hataları

> Tablo numarası 8617. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Package Error$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Package Error]`.

**Birincil anahtar:** `Package Code`, `Table ID`, `Record No.`, `Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Record No.` | Integer |  | Kayıt numarası | 3 |
| `Field ID` | Integer |  | Alan numarası | 4 |
| `Field Name` | Text | 30 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 5 |
| `Error Text` | Text | 250 | Hata metni | 6 |
| `Field Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 7 |
| `Error Type` | Option |  | Hata türü (0 boş, 1 Tablo ilişkisi) | 8 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 9 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |
| `Record No.` | [`Config. Package Record`](#config-package-record) | No. ile eşleşir; Package Code = Package Code; Table ID = Table ID |

## Config. Package Filter

Yapılandırma paketinin tablo süzgeçleri

> Tablo numarası 8626. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Package Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Package Filter]`.

**Birincil anahtar:** `Package Code`, `Table ID`, `Processing Rule No.`, `Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Processing Rule No.` | Integer |  | İşleme kuralı numarası | 3 |
| `Field ID` | Integer |  | Alan numarası | 5 |
| `Field Name` | Text | 30 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 6 |
| `Field Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 7 |
| `Field Filter` | Text | 250 | Alan süzgeci | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |

## Config. Line

Yapılandırma çalışma sayfası satırları

> Tablo numarası 8622. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Line]`.

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 1 |
| `Line Type` | Option |  | Satır türü (0 Alan, 1 Grup, 2 Tablo) | 2 |
| `Table ID` | Integer |  | Tablo numarası | 3 |
| `Name` | Text | 250 | Ad | 4 |
| `Company Filter` | Text | 30 | Şirket süzgeci; FlowFilter, SQL'de yok | 5 |
| `Company Filter (Source Table)` | Text | 30 | Kaynak tablo için şirket süzgeci; FlowFilter, SQL'de yok | 6 |
| `No. of Records` | Integer |  | Kayıt sayısı; FlowField, SQL'de yok, kaynağı Table Information | 8 |
| `No. of Records (Source Table)` | Integer |  | Kaynak tablodaki kayıt sayısı; FlowField, SQL'de yok, kaynağı Table Information | 9 |
| `Licensed Table` | Boolean |  | Tablo lisans kapsamında; FlowField, SQL'de yok, kaynağı License Permission | 10 |
| `Promoted Table` | Boolean |  | Öne çıkan tablo | 11 |
| `Dimensions as Columns` | Boolean |  | Boyutlar sütun olarak | 12 |
| `Copying Available` | Boolean |  | Kopyalama yapılabilir | 13 |
| `Page ID` | Integer |  | Sayfa numarası | 14 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 15 |
| `Starting Date` | Date |  | Başlangıç tarihi | 18 |
| `Ending Date` | Date |  | Bitiş tarihi | 19 |
| `Responsible ID` | Code | 50 | Sorumlu kullanıcı | 20 |
| `Status` | Option |  | Durum (0 boş, 1 Sürüyor, 2 Tamamlandı, 3 Yok sayıldı, 4 Bloke) | 21 |
| `Vertical Sorting` | Integer |  | Sıralama değeri | 25 |
| `Data Origin` | Text | 50 | Verinin kaynağı | 26 |
| `Reference` | Text | 250 | Referans | 28 |
| `Licensed Page` | Boolean |  | Sayfa lisans kapsamında; FlowField, SQL'de yok, kaynağı License Permission | 30 |
| `No. of Question Groups` | Integer |  | Soru grubu sayısı; FlowField, SQL'de yok, kaynağı Config. Question Area | 31 |
| `Parent Line No.` | Integer |  | Üst satır numarası | 32 |
| `Package Code` | Code | 20 | Paket kodu | 36 |
| `Package Caption` | Text | 50 | Paket alanının başlığı; FlowField, SQL'de yok, kaynağı Config. Package | 37 |
| `Package Exists` | Boolean |  | Paketi var; FlowField, SQL'de yok, kaynağı Config. Package | 38 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Responsible ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |

## Config. Table Processing Rule

Paket kayıtlarına uygulanan işleme kuralları

> Tablo numarası 8631. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Table Processing Rule$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Table Processing Rule]`.

**Birincil anahtar:** `Package Code`, `Table ID`, `Rule No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Rule No.` | Integer |  | Kural numarası | 3 |
| `Action` | Option |  | Eylem (0 boş, 1 Özel, 2 Kaydet, 3 Fatura, 4 Sevkiyat, 5 Teslim al) | 4 |
| `Custom Processing Codeunit ID` | Integer |  | Özel işleme codeunit numarası | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |

## Config. Related Table

Yapılandırma satırının ilişkili tabloları

> Tablo numarası 8625. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Related Table$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Related Table]`.

**Birincil anahtar:** `Table ID`, `Relation Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Relation Table ID` | Integer |  | İlişkili tablo numarası | 2 |
| `Relation Table Name` | Text | 250 | İlişkili tablonun adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 3 |
| `Related Fields` | Integer |  | İlişkili alanlar; FlowField, SQL'de yok, kaynağı Config. Related Field | 4 |
| `In Worksheet` | Boolean |  | Çalışma sayfasında var; FlowField, SQL'de yok, kaynağı Config. Line | 5 |

## Config. Related Field

Yapılandırma satırının ilişkili alanları

> Tablo numarası 8624. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Related Field$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Related Field]`.

**Birincil anahtar:** `Table ID`, `Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Field ID` | Integer |  | Alan numarası | 2 |
| `Field Name` | Text | 30 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 3 |
| `Field Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 4 |
| `Relation Table ID` | Integer |  | İlişkili tablo numarası | 8 |
| `Relation Table Name` | Text | 250 | İlişkili tablonun adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 9 |

## Config. Field Map

Paket alanında eski değerin yeni değere dönüşümü

> Tablo numarası 8629. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Field Map$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Field Map]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Field ID` | Integer |  | Alan numarası | 3 |
| `Field Name` | Text | 30 | Alan adı | 4 |
| `Old Value` | Text | 2048 | Eski değer | 5 |
| `New Value` | Text | 2048 | Yeni değer | 6 |
| `ID` | BigInteger |  | Kimlik numarası | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |

## Config. Selection

Pakete eklenecek yapılandırma satırları

> Tablo numarası 8621. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Selection$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Selection]`.

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Name` | Text | 250 | Ad | 3 |
| `Line Type` | Option |  | Satır türü (0 Alan, 1 Grup, 2 Tablo) | 4 |
| `Parent Line No.` | Integer |  | Üst satır numarası | 5 |
| `Selected` | Boolean |  | Seçildi | 6 |
| `Vertical Sorting` | Integer |  | Sıralama değeri | 25 |

## Config. Questionnaire

Yapılandırma anketleri

> Tablo numarası 8610. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Questionnaire$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Questionnaire]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Config. Question Area

Yapılandırma anketinin soru alanları

> Tablo numarası 8611. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Question Area$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Question Area]`.

**Birincil anahtar:** `Questionnaire Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Questionnaire Code` | Code | 10 | Anket kodu | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Table ID` | Integer |  | Tablo numarası | 4 |
| `Table Name` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 5 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 6 |
| `No. of Questions` | Integer |  | Soru sayısı; FlowField, SQL'de yok, kaynağı Config. Question | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Questionnaire Code` | [`Config. Questionnaire`](#config-questionnaire) | Code ile eşleşir |

## Config. Question

Yapılandırma anketinin soru ve yanıtları

> Tablo numarası 8612. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Question$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Question]`.

**Birincil anahtar:** `Questionnaire Code`, `Question Area Code`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Questionnaire Code` | Code | 10 | Anket kodu | 1 |
| `Question Area Code` | Code | 10 | Soru alanı kodu | 2 |
| `No.` | Integer |  | Numara | 3 |
| `Question` | Text | 250 | Soru | 4 |
| `Answer Option` | Text | 250 | Yanıt seçeneği | 5 |
| `Answer` | Text | 250 | Yanıt | 6 |
| `Table ID` | Integer |  | Tablo numarası | 7 |
| `Field ID` | Integer |  | Alan numarası | 8 |
| `Reference` | Text | 250 | Referans | 9 |
| `Question Origin` | Text | 30 | Sorunun kaynağı | 10 |
| `Field Name` | Text | 30 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 11 |
| `Field Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Questionnaire Code` | [`Config. Questionnaire`](#config-questionnaire) | Code ile eşleşir |
| `Question Area Code` | [`Config. Question Area`](#config-question-area) | Code ile eşleşir; Questionnaire Code = Questionnaire Code |

## Config. Template Header

Veri şablonu başlıkları

> Tablo numarası 8618. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Template Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Template Header]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Table ID` | Integer |  | Tablo numarası | 3 |
| `Table Name` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 4 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 5 |
| `Used In Hierarchy` | Boolean |  | Hiyerarşide kullanılıyor; FlowField, SQL'de yok, kaynağı Config. Template Line | 6 |
| `Enabled` | Boolean |  | Etkin | 7 |
| `Instance No. Series` | Code | 20 | Oluşan kaydın numara serisi | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Instance No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Config. Template Line

Veri şablonu satırları

> Tablo numarası 8619. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Template Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Template Line]`.

**Birincil anahtar:** `Data Template Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Data Template Code` | Code | 10 | Veri şablonu kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Enum |  | Tür (0 Alan, 1 Şablon, 2 İlişkili şablon) | 3 |
| `Field ID` | Integer |  | Alan numarası | 4 |
| `Field Name` | Text | 30 | Alan adı | 5 |
| `Table ID` | Integer |  | Tablo numarası | 6 |
| `Table Name` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 7 |
| `Template Code` | Code | 10 | Şablon kodu | 8 |
| `Template Description` | Text | 100 | Şablon açıklaması; FlowField, SQL'de yok, kaynağı Config. Template Header | 9 |
| `Mandatory` | Boolean |  | Zorunlu | 10 |
| `Reference` | Text | 250 | Referans | 11 |
| `Default Value` | Text | 2048 | Varsayılan değer | 12 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 13 |
| `Field Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 14 |
| `Skip Relation Check` | Boolean |  | İlişki denetimini atla | 15 |
| `Language ID` | Integer |  | Dil numarası (Windows LCID; Türkçe 1055) | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Template Code` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir |
| `Template Code` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir |

## Config. Tmpl. Selection Rules

Hangi durumda hangi veri şablonunun kullanılacağı

> Tablo numarası 8620. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Tmpl_ Selection Rules$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Tmpl_ Selection Rules]`.

**Birincil anahtar:** `Table ID`, `Template Code`, `Page ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Template Code` | Code | 10 | Şablon kodu | 2 |
| `Selection Criteria` | Blob |  | Seçim ölçütü | 5 |
| `Description` | Text | 250 | Açıklama; FlowField, SQL'de yok, kaynağı Config. Template Header | 6 |
| `Order` | Integer |  | Sıra | 10 |
| `Page ID` | Integer |  | Sayfa numarası | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Template Code` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir; Table ID = Table ID |

## Data Exch. Def

Veri alışverişi tanımları (banka dosyası, e-belge)

> Tablo numarası 1222. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_ Def$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_ Def]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Type` | Enum |  | Tür (0 Banka ekstresi alma, 1 Ödeme dosyası verme, 2 Bordro alma, 3 Genel içe aktarma, 4 Çek bildirimi verme, 5 Genel dışa aktarma) | 3 |
| `Reading/Writing XMLport` | Integer |  | Okuma/yazma XMLport numarası | 4 |
| `Header Lines` | Integer |  | Başlık satırı sayısı | 5 |
| `Header Tag` | Text | 250 | Başlık etiketi | 8 |
| `Footer Tag` | Text | 250 | Alt bilgi etiketi | 9 |
| `Column Separator` | Option |  | Sütun ayırıcısı (0 boş, 1 Sekme, 2 Noktalı virgül, 3 Virgül, 4 Boşluk, 5 Özel) | 10 |
| `File Encoding` | Option |  | Dosya kodlaması (0 MS-DOS, 1 UTF-8, 2 UTF-16, 3 Windows) | 11 |
| `File Type` | Option |  | Dosya türü (0 XML, 1 Değişken uzunluklu metin, 2 Sabit uzunluklu metin, 3 JSON) | 13 |
| `Ext. Data Handling Codeunit` | Integer |  | Dış veri codeunit numarası | 14 |
| `Reading/Writing Codeunit` | Integer |  | Okuma/yazma codeunit numarası | 15 |
| `Validation Codeunit` | Integer |  | Doğrulama codeunit numarası | 16 |
| `Data Handling Codeunit` | Integer |  | Veri işleme codeunit numarası | 17 |
| `User Feedback Codeunit` | Integer |  | Geri bildirim codeunit numarası | 18 |
| `Custom Column Separator` | Text | 10 | Özel sütun ayırıcısı | 19 |
| `Line Separator` | Option |  | Satır ayırıcısı (0 CRLF, 1 CR, 2 LF) | 20 |

## Data Exchange Type

Gelen belge için veri alışverişi türleri

> Tablo numarası 1213. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exchange Type$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exchange Type]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Data Exch. Def. Code` | Code | 20 | Veri alışverişi tanımı kodu | 3 |
| `Entity Type` | Option |  | Belge türü (0 Fatura, 1 Alacak dekontu) | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. Def. Code` | [`Data Exch. Def`](#data-exch-def) | Code ile eşleşir |

## Data Exch. Line Def

Veri alışverişi dosyasının satır türleri

> Tablo numarası 1227. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_ Line Def$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_ Line Def]`.

**Birincil anahtar:** `Data Exch. Def Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Veri alışverişi tanımı kodu | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Column Count` | Integer |  | Sütun sayısı | 4 |
| `Data Line Tag` | Text | 250 | Veri satırının XML etiketi | 5 |
| `Namespace` | Text | 250 | XML ad alanı | 6 |
| `Parent Code` | Code | 20 | Üst satır tanımı kodu | 10 |
| `Line Type` | Option |  | Satır türü (0 Ayrıntı, 1 Başlık, 2 Alt bilgi) | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Code ile eşleşir |
| `Parent Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Code ile eşleşir; Data Exch. Def Code = Data Exch. Def Code |

## Data Exch. Column Def

Dosya sütunlarının tanımı

> Tablo numarası 1223. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_ Column Def$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_ Column Def]`.

**Birincil anahtar:** `Data Exch. Def Code`, `Data Exch. Line Def Code`, `Column No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Veri alışverişi tanımı kodu | 1 |
| `Column No.` | Integer |  | Sütun numarası | 2 |
| `Name` | Text | 250 | Ad | 3 |
| `Show` | Boolean |  | Göster | 4 |
| `Data Type` | Option |  | Veri türü (0 Metin, 1 Tarih, 2 Ondalık sayı, 3 Tarih ve saat, 4 Evet/hayır) | 5 |
| `Data Format` | Text | 100 | Veri biçimi | 6 |
| `Data Formatting Culture` | Text | 10 | Verinin kültür kodu | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Data Exch. Line Def Code` | Code | 20 | Veri alışverişi satır tanımı kodu | 10 |
| `Length` | Integer |  | Uzunluk | 11 |
| `Constant` | Text | 30 | Sabit değer | 12 |
| `Path` | Text | 250 | Dosyadaki yol | 13 |
| `Negative-Sign Identifier` | Text | 30 | Eksi işareti | 14 |
| `Text Padding Required` | Boolean |  | Metin doldurma gerekli | 15 |
| `Pad Character` | Text | 1 | Doldurma karakteri | 16 |
| `Justification` | Option |  | Hizalama (0 Sağ, 1 Sol) | 17 |
| `Use Node Name as Value` | Boolean |  | Düğüm adını değer olarak kullan | 18 |
| `Blank Zero` | Boolean |  | Sıfırı boş yaz | 19 |
| `Export If Not Blank` | Boolean |  | Boş değilse aktar | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Code ile eşleşir |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Code ile eşleşir; Data Exch. Def Code = Data Exch. Def Code |

## Data Exch. Mapping

Dosya satırının yazılacağı tablo

> Tablo numarası 1224. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_ Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_ Mapping]`.

**Birincil anahtar:** `Data Exch. Def Code`, `Data Exch. Line Def Code`, `Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Veri alışverişi tanımı kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Name` | Text | 250 | Ad | 3 |
| `Mapping Codeunit` | Integer |  | Eşleme codeunit numarası | 4 |
| `Data Exch. No. Field ID` | Integer |  | Veri alışverişi numarasının yazılacağı alan | 6 |
| `Data Exch. Line Field ID` | Integer |  | Satır numarasının yazılacağı alan | 7 |
| `Data Exch. Line Def Code` | Code | 20 | Veri alışverişi satır tanımı kodu | 8 |
| `Pre-Mapping Codeunit` | Integer |  | Eşleme öncesi codeunit numarası | 9 |
| `Post-Mapping Codeunit` | Integer |  | Eşleme sonrası codeunit numarası | 10 |
| `Use as Intermediate Table` | Boolean |  | Ara tablo olarak kullan | 20 |
| `Key Index` | Integer |  | Kullanılacak anahtarın sırası | 21 |
| `Key` | Text | 250 | Kullanılacak anahtar; FlowField, SQL'de yok, kaynağı Key | 22 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Code ile eşleşir |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Code ile eşleşir; Data Exch. Def Code = Data Exch. Def Code |

## Data Exch. Field Mapping

Dosya sütunu ile tablo alanı eşlemesi

> Tablo numarası 1225. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_ Field Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_ Field Mapping]`.

**Birincil anahtar:** `Data Exch. Def Code`, `Data Exch. Line Def Code`, `Table ID`, `Column No.`, `Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Veri alışverişi tanımı kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Column No.` | Integer |  | Sütun numarası | 3 |
| `Field ID` | Integer |  | Alan numarası | 4 |
| `Optional` | Boolean |  | İsteğe bağlı | 5 |
| `Use Default Value` | Boolean |  | Varsayılan değeri kullan | 6 |
| `Default Value` | Text | 250 | Varsayılan değer | 7 |
| `Data Exch. Line Def Code` | Code | 20 | Veri alışverişi satır tanımı kodu | 8 |
| `Multiplier` | Decimal |  | Çarpan | 9 |
| `Target Table ID` | Integer |  | Hedef tablo numarası | 10 |
| `Target Field ID` | Integer |  | Hedef alan numarası | 11 |
| `Target Table Caption` | Text | 250 | Hedef tablo adı; FlowField, SQL'de yok, kaynağı Table Metadata | 12 |
| `Target Table Field Caption` | Text | 80 | Hedef alan adı; FlowField, SQL'de yok, kaynağı Field | 14 |
| `Transformation Rule` | Code | 20 | Dönüştürme kuralı | 20 |
| `Overwrite Value` | Boolean |  | Değerin üzerine yaz | 21 |
| `Priority` | Integer |  | Öncelik | 30 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Code ile eşleşir |
| `Table ID` | [`Data Exch. Mapping`](#data-exch-mapping) | Table ID ile eşleşir |
| `Column No.` | [`Data Exch. Column Def`](#data-exch-column-def) | Column No. ile eşleşir; Data Exch. Def Code = Data Exch. Def Code; Data Exch. Line Def Code = Data Exch. Line Def Code |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Code ile eşleşir; Data Exch. Def Code = Data Exch. Def Code |
| `Transformation Rule` | [`Transformation Rule`](#transformation-rule) | Code ile eşleşir |

## Data Exch. Field Grouping

Dosya aktarmada satırları gruplayan alanlar

> Tablo numarası 1238. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_ Field Grouping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_ Field Grouping]`.

**Birincil anahtar:** `Data Exch. Def Code`, `Data Exch. Line Def Code`, `Table ID`, `Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Data Exch. Def Code` | Code | 20 | Veri alışverişi tanımı kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Data Exch. Line Def Code` | Code | 20 | Veri alışverişi satır tanımı kodu | 3 |
| `Field ID` | Integer |  | Alan numarası | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Code ile eşleşir |
| `Table ID` | [`Data Exch. Mapping`](#data-exch-mapping) | Table ID ile eşleşir |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Code ile eşleşir; Data Exch. Def Code = Data Exch. Def Code |

## Data Exch. Table Filter

Veri alışverişinde kullanılan tablo süzgeçleri

> Tablo numarası 1233. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_ Table Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_ Table Filter]`.

**Birincil anahtar:** `Data Exch. No.`, `Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Data Exch. No.` | Integer |  | Veri alışverişi numarası | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Table Filters` | Blob |  | Tablo süzgeçleri | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. No.` | [`Data Exch.`](#data-exch) | Entry No. ile eşleşir |

## Data Exch.

Çalıştırılan veri alışverişleri

> Tablo numarası 1220. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `File Name` | Text | 250 | Dosya adı | 2 |
| `File Content` | Blob |  | Dosya içeriği | 3 |
| `Data Exch. Def Code` | Code | 20 | Veri alışverişi tanımı kodu | 4 |
| `Data Exch. Line Def Code` | Code | 20 | Veri alışverişi satır tanımı kodu | 5 |
| `Table Filters` | Blob |  | Tablo süzgeçleri | 6 |
| `Incoming Entry No.` | Integer |  | Gelen belge numarası | 10 |
| `Related Record` | RecordId |  | İlgili kayıt | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](#data-exch-def) | Code ile eşleşir |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Code ile eşleşir; Data Exch. Def Code = Data Exch. Def Code |
| `Incoming Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Entry No. ile eşleşir |

## Data Exch. Field

Okunan dosyanın alan değerleri

> Tablo numarası 1221. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_ Field$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_ Field]`.

**Birincil anahtar:** `Data Exch. No.`, `Line No.`, `Column No.`, `Node ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Data Exch. No.` | Integer |  | Veri alışverişi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Column No.` | Integer |  | Sütun numarası | 3 |
| `Value` | Text | 250 | Değer | 4 |
| `Node ID` | Text | 250 | XML düğüm numarası | 5 |
| `Data Exch. Line Def Code` | Code | 20 | Veri alışverişi satır tanımı kodu | 6 |
| `Parent Node ID` | Text | 250 | Üst XML düğüm numarası | 10 |
| `Data Exch. Def Code` | Code | 20 | Veri alışverişi tanımı kodu; FlowField, SQL'de yok, kaynağı Data Exch. | 11 |
| `Value BLOB` | Blob |  | Uzun değer (BLOB) | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. No.` | [`Data Exch.`](#data-exch) | Entry No. ile eşleşir |
| `Data Exch. Line Def Code` | [`Data Exch. Line Def`](#data-exch-line-def) | Code ile eşleşir |

## Intermediate Data Import

Gelen belgenin ara tablodaki değerleri

> Tablo numarası 1214. SQL adı: Business Central'da `[ŞİRKET ADI$Intermediate Data Import$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Intermediate Data Import]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Data Exch. No.` | Integer |  | Veri alışverişi numarası | 2 |
| `Table ID` | Integer |  | Tablo numarası | 3 |
| `Record No.` | Integer |  | Kayıt numarası | 4 |
| `Field ID` | Integer |  | Alan numarası | 5 |
| `Value` | Text | 250 | Değer | 6 |
| `Validate Only` | Boolean |  | Yalnızca doğrula | 7 |
| `Parent Record No.` | Integer |  | Üst kaydın numarası | 8 |
| `Value BLOB` | Blob |  | Uzun değer (BLOB) | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. No.` | [`Data Exch.`](#data-exch) | Entry No. ile eşleşir |

## Transformation Rule

Aktarmada değer dönüştürme kuralları

> Tablo numarası 1237. SQL adı: Business Central'da `[ŞİRKET ADI$Transformation Rule$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Transformation Rule]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Connector - Avalara `$f35c56a6-7c5f-4dbe-89c4-fef5145d00f4`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Transformation Type` | Enum |  | Dönüştürme türü | 3 |
| `Find Value` | Text | 250 | Aranan değer | 10 |
| `Replace Value` | Text | 250 | Yerine yazılan değer | 11 |
| `Starting Text` | Text | 250 | Başlangıç metni | 12 |
| `Ending Text` | Text | 250 | Bitiş metni | 13 |
| `Start Position` | Integer |  | Başlangıç konumu | 15 |
| `Length` | Integer |  | Uzunluk | 16 |
| `Data Format` | Text | 100 | Veri biçimi | 18 |
| `Data Formatting Culture` | Text | 10 | Verinin kültür kodu | 20 |
| `Next Transformation Rule` | Code | 20 | Sonraki dönüştürme kuralı | 30 |
| `Table ID` | Integer |  | Tablo numarası | 50 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 51 |
| `Source Field ID` | Integer |  | Kaynak alan numarası | 52 |
| `Source Field Caption` | Text | 250 | Kaynak alan adı; FlowField, SQL'de yok, kaynağı Field | 53 |
| `Target Field ID` | Integer |  | Hedef alan numarası | 54 |
| `Target Field Caption` | Text | 250 | Hedef alan adı; FlowField, SQL'de yok, kaynağı Field | 55 |
| `Field Lookup Rule` | Option |  | Alan arama kuralı (0 boş, 1 Hedef boşsa özgün değer) | 56 |
| `Precision` | Decimal |  | Hassasiyet | 57 |
| `Direction` | Text | 1 | Yön | 58 |
| `Extract From Date Type` | Enum |  | Tarihten çıkarılacak bölüm (1 Gün, 2 Ay, 3 Yıl) | 70 |
| `Lookup Table ID` | Integer |  | Değerin aranacağı tablo numarası; E-Document Connector - Avalara eklentisi | 6370 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Next Transformation Rule` | [`Transformation Rule`](#transformation-rule) | Code ile eşleşir |

## XML Schema

İçe alınan XML şemaları

> Tablo numarası 9600. SQL adı: Business Central'da `[ŞİRKET ADI$XML Schema$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$XML Schema]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Target Namespace` | Text | 250 | Hedef ad alanı | 3 |
| `XSD` | Blob |  | Şema dosyası (XSD) | 4 |
| `Indentation` | Integer |  | Girinti düzeyi | 6 |
| `Path` | Text | 250 | Dosyadaki yol | 7 |
| `Target Namespace Aliases` | Text | 250 | Ad alanı kısaltmaları | 10 |

## XML Schema Element

XML şemasının öğeleri

> Tablo numarası 9610. SQL adı: Business Central'da `[ŞİRKET ADI$XML Schema Element$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$XML Schema Element]`.

**Birincil anahtar:** `XML Schema Code`, `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `XML Schema Code` | Code | 20 | XML şema kodu | 1 |
| `ID` | Integer |  | Kimlik numarası | 2 |
| `Parent ID` | Integer |  | Üst öğe numarası | 3 |
| `Node Name` | Text | 250 | Düğüm adı | 4 |
| `Node Type` | Option |  | Düğüm türü (0 Öğe, 1 Öznitelik, 2 Tanım düğümü) | 5 |
| `Data Type` | Text | 250 | Veri türü | 6 |
| `MinOccurs` | Integer |  | En az kaç kez geçer | 7 |
| `MaxOccurs` | Integer |  | En çok kaç kez geçer | 8 |
| `Choice` | Boolean |  | Seçmeli öğe | 9 |
| `Sort Key` | Text | 200 | Sıralama anahtarı | 20 |
| `Indentation` | Integer |  | Girinti düzeyi | 21 |
| `Visible` | Boolean |  | Görünür | 22 |
| `Selected` | Boolean |  | Seçildi | 23 |
| `Simple Data Type` | Text | 50 | Basit veri türü | 24 |
| `Defintion XML Schema Code` | Code | 20 | Tanımın bulunduğu şema kodu | 25 |
| `Definition XML Schema ID` | Integer |  | Tanımın bulunduğu öğe numarası | 26 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `XML Schema Code` | [`XML Schema`](#xml-schema) | Code ile eşleşir |

## XML Schema Restriction

XML şeması öğesinin izin verilen değerleri

> Tablo numarası 9611. SQL adı: Business Central'da `[ŞİRKET ADI$XML Schema Restriction$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$XML Schema Restriction]`.

**Birincil anahtar:** `XML Schema Code`, `Element ID`, `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `XML Schema Code` | Code | 20 | XML şema kodu | 1 |
| `Element ID` | Integer |  | Öğe numarası | 2 |
| `ID` | Integer |  | Kimlik numarası | 3 |
| `Value` | Text | 250 | Değer | 4 |
| `Simple Data Type` | Text | 50 | Basit veri türü | 25 |
| `Type` | Option |  | Tür (0 Değer, 1 Matrah) | 26 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `XML Schema Code` | [`XML Schema Element`](#xml-schema-element) | XML Schema Code ile eşleşir |
| `Element ID` | [`XML Schema Element`](#xml-schema-element) | ID ile eşleşir; XML Schema Code = XML Schema Code |

## Referenced XML Schema

XML şemasının başvurduğu şemalar

> Tablo numarası 9612. SQL adı: Business Central'da `[ŞİRKET ADI$Referenced XML Schema$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Referenced XML Schema]`.

**Birincil anahtar:** `Code`, `Referenced Schema Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Referenced Schema Code` | Code | 20 | Başvurulan şemanın kodu | 2 |
| `Referenced Schema Namespace` | Text | 250 | Başvurulan şemanın ad alanı | 3 |

## Data Migration Setup

Veri aktarımında kullanılan varsayılan şablonlar

> Tablo numarası 1806. SQL adı: Business Central'da `[ŞİRKET ADI$Data Migration Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Migration Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Default Customer Template` | Code | 10 | Varsayılan müşteri şablonu | 2 |
| `Default Vendor Template` | Code | 10 | Varsayılan satıcı şablonu | 3 |
| `Default Item Template` | Code | 10 | Varsayılan stok şablonu | 4 |
| `Default Account Template` | Code | 10 | Varsayılan hesap şablonu | 5 |
| `Default Posting Group Template` | Code | 10 | Varsayılan muhasebe grubu şablonu | 6 |
| `Default Cust. Posting Template` | Code | 10 | Varsayılan müşteri grubu şablonu | 7 |
| `Default Vend. Posting Template` | Code | 10 | Varsayılan satıcı grubu şablonu | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default Customer Template` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir |
| `Default Vendor Template` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir |
| `Default Item Template` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir |

## Data Migration Status

Veri aktarımının tablo bazında ilerlemesi

> Tablo numarası 1799. SQL adı: Business Central'da `[ŞİRKET ADI$Data Migration Status$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Migration Status]`.

**Birincil anahtar:** `Migration Type`, `Destination Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Migration Type` | Text | 250 | Aktarım türü | 1 |
| `Destination Table ID` | Integer |  | Hedef tablo numarası | 2 |
| `Total Number` | Integer |  | Toplam kayıt sayısı | 3 |
| `Migrated Number` | Integer |  | Aktarılan kayıt sayısı | 4 |
| `Progress Percent` | Decimal |  | İlerleme (%) | 5 |
| `Status` | Option |  | Durum (0 Bekliyor, 1 Sürüyor, 2 Tamamlandı, 3 Hatalarla tamamlandı, 4 Durduruldu, 5 Başarısız) | 6 |
| `Source Staging Table ID` | Integer |  | Kaynak ara tablo numarası | 7 |
| `Migration Codeunit To Run` | Integer |  | Aktarımı yapan codeunit numarası | 8 |
| `Error Count` | Integer |  | Hata sayısı; FlowField, SQL'de yok, kaynağı Data Migration Error | 9 |

## Data Migration Error

Veri aktarımının hataları

> Tablo numarası 1797. SQL adı: Business Central'da `[ŞİRKET ADI$Data Migration Error$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Migration Error]`.

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Integer |  | Kayıt numarası | 1 |
| `Migration Type` | Text | 250 | Aktarım türü | 2 |
| `Destination Table ID` | Integer |  | Hedef tablo numarası | 3 |
| `Source Staging Table Record ID` | RecordId |  | Ara tablodaki kaydın RecordID değeri | 4 |
| `Error Message` | Text | 250 | Hata iletisi | 5 |
| `Scheduled For Retry` | Boolean |  | Yeniden denenecek | 6 |
| `Error Dismissed` | Boolean |  | Hata yok sayıldı | 9 |
| `Exception Message` | Blob |  | Hata iletisi | 10 |
| `Exception Call Stack` | Blob |  | Hata çağrı yığını | 11 |
| `Last Record Under Processing` | Text | 2048 | İşlenen son kayıt | 12 |
| `Records Under Processing Log` | Blob |  | İşlenen kayıtların günlüğü | 15 |

## CDS Connection Setup

Dataverse bağlantı kurulumu (tek satır)

> Tablo numarası 7200. SQL adı: Business Central'da `[ŞİRKET ADI$CDS Connection Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$CDS Connection Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 20 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Server Address` | Text | 250 | Dataverse adresi | 2 |
| `User Name` | Text | 250 | Kullanıcı adı | 3 |
| `User Password Key` | Guid |  | Kullanıcı parolasının saklama kimliği | 4 |
| `Is Enabled` | Boolean |  | Bağlantı açık | 60 |
| `Business Events Enabled` | Boolean |  | İş olayları açık | 61 |
| `Proxy Version` | Integer |  | Bağlayıcı sürümü | 76 |
| `CurrencyDecimalPrecision` | Integer |  | Tutarların ondalık basamağı | 118 |
| `BaseCurrencyId` | Guid |  | Temel para birimi kimliği | 124 |
| `BaseCurrencyPrecision` | Integer |  | Temel para birimi hassasiyeti | 133 |
| `BaseCurrencySymbol` | Text | 5 | Temel para birimi simgesi | 134 |
| `Authentication Type` | Option |  | Kimlik doğrulama türü (0 OAuth 2.0, 1 Active Directory, 2 IFD, 3 OAuth) | 135 |
| `Connection String` | Text | 2048 | Bağlantı dizesi | 136 |
| `Domain` | Text | 250 | Etki alanı | 137 |
| `Disable Reason` | Text | 250 | Kapatılma nedeni | 139 |
| `Ownership Model` | Option |  | Kayıt sahipliği (0 boş, 1 Kişi, 2 Ekip) | 140 |
| `Business Unit Id` | Guid |  | İş birimi kaydının SystemId değeri | 150 |
| `Business Unit Name` | Text | 160 | Dataverse iş birimi adı | 151 |
| `Client Id` | Text | 250 | Uygulama (istemci) kimliği | 153 |
| `Client Secret Key` | Guid |  | İstemci gizli bilgisinin saklama anahtarı | 154 |
| `Redirect URL` | Text | 250 | Yönlendirme adresi | 155 |
| `Virtual Tables Config Id` | Guid |  | Sanal tablo yapılandırması kimliği | 156 |
| `BaseCurrencyCode` | Text | 5 | Temel para birimi kodu | 241 |
| `Dataverse Cloud` | Enum |  | Dataverse bulut türü | 242 |

## CRM Connection Setup

Dynamics 365 Sales bağlantı kurulumu (tek satır)

> Tablo numarası 5330. SQL adı: Business Central'da `[ŞİRKET ADI$CRM Connection Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$CRM Connection Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 20 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Server Address` | Text | 250 | Dataverse adresi | 2 |
| `User Name` | Text | 250 | Kullanıcı adı | 3 |
| `User Password Key` | Guid |  | Kullanıcı parolasının saklama kimliği | 4 |
| `Restore Connection` | Boolean |  | Bağlantıyı geri yükle | 59 |
| `Is Enabled` | Boolean |  | Bağlantı açık | 60 |
| `CRM Version` | Text | 30 | CRM sürümü | 63 |
| `Use Newest UI` | Boolean |  | Yeni arayüzü kullan | 64 |
| `Newest UI AppModuleId` | Text | 50 | Yeni arayüzün uygulama kimliği | 65 |
| `Is S.Order Integration Enabled` | Boolean |  | Satış siparişi bütünleşmesi açık | 66 |
| `Is CRM Solution Installed` | Boolean |  | CRM çözümü kurulu | 67 |
| `Dynamics NAV URL` | Text | 250 | Business Central adresi | 69 |
| `Default CRM Price List ID` | Guid |  | Varsayılan CRM fiyat listesi | 75 |
| `Proxy Version` | Integer |  | Bağlayıcı sürümü | 76 |
| `Auto Create Sales Orders` | Boolean |  | Satış siparişlerini kendiliğinden oluştur | 80 |
| `Auto Process Sales Quotes` | Boolean |  | Satış tekliflerini kendiliğinden işle | 81 |
| `CurrencyDecimalPrecision` | Integer |  | Tutarların ondalık basamağı | 118 |
| `BaseCurrencyId` | Guid |  | Temel para birimi kimliği | 124 |
| `BaseCurrencyPrecision` | Integer |  | Temel para birimi hassasiyeti | 133 |
| `BaseCurrencySymbol` | Text | 5 | Temel para birimi simgesi | 134 |
| `Authentication Type` | Option |  | Kimlik doğrulama türü (0 OAuth 2.0, 1 Active Directory, 2 IFD, 3 OAuth) | 135 |
| `Connection String` | Text | 250 | Bağlantı dizesi | 136 |
| `Domain` | Text | 250 | Etki alanı | 137 |
| `Server Connection String` | Blob |  | Sunucu bağlantı dizesi | 138 |
| `Disable Reason` | Text | 250 | Kapatılma nedeni | 139 |
| `Item Availability Enabled` | Boolean |  | Stok kullanılabilirliği gösterilir | 140 |
| `Bidirectional Sales Order Int.` | Boolean |  | Çift yönlü satış siparişi eşitlemesi | 141 |
| `Unit Group Mapping Enabled` | Boolean |  | Birim grubu eşlemesi açık | 151 |

## Integration Table Mapping

Dataverse/CRM tablo eşlemeleri

> Tablo numarası 5335. SQL adı: Business Central'da `[ŞİRKET ADI$Integration Table Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Integration Table Mapping]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Master Data Management `$a01864f8-9c3f-42f6-8328-8d7be1ce3e20`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 20 | Ad | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Integration Table ID` | Integer |  | Karşı (Dataverse) tablo numarası | 3 |
| `Synch. Codeunit ID` | Integer |  | Eşitleme codeunit numarası | 4 |
| `Integration Table UID Fld. No.` | Integer |  | Karşı tablonun anahtar alan numarası | 5 |
| `Int. Tbl. Modified On Fld. No.` | Integer |  | Karşı tablonun değişiklik alanı numarası | 6 |
| `Int. Table UID Field Type` | Integer |  | Karşı tablonun anahtar alan türü | 7 |
| `Table Config Template Code` | Code | 10 | Bu taraftaki kayıt şablonu | 8 |
| `Int. Tbl. Config Template Code` | Code | 10 | Karşı taraftaki kayıt şablonu | 9 |
| `Direction` | Option |  | Yön (0 Çift yönlü, 1 Karşı tabloya, 2 Karşı tablodan) | 10 |
| `Int. Tbl. Caption Prefix` | Text | 30 | Karşı tablo adının ön eki | 11 |
| `Synch. Int. Tbl. Mod. On Fltr.` | DateTime |  | Karşı tarafta değişiklik zamanı süzgeci | 12 |
| `Synch. Modified On Filter` | DateTime |  | Son eşitlenen değişiklik zamanı süzgeci | 13 |
| `Table Filter` | Blob |  | Tablo adı süzgeci | 14 |
| `Integration Table Filter` | Blob |  | Karşı tablo adı süzgeci | 15 |
| `Synch. Only Coupled Records` | Boolean |  | Yalnızca eşlenmiş kayıtları eşitle | 16 |
| `Parent Name` | Code | 20 | Üst eşleme adı | 17 |
| `Graph Delta Token` | Text | 250 | Microsoft Graph değişiklik belirteci | 18 |
| `Int. Tbl. Delta Token Fld. No.` | Integer |  | Karşı tablonun değişiklik belirteci alanı | 19 |
| `Int. Tbl. ChangeKey Fld. No.` | Integer |  | Karşı tablonun sürüm anahtarı alanı | 20 |
| `Int. Tbl. State Fld. No.` | Integer |  | Karşı tablonun durum alanı | 21 |
| `Delete After Synchronization` | Boolean |  | Eşitlemeden sonra sil | 22 |
| `BC Rec Page Id` | Integer |  | Business Central kayıt sayfası numarası | 23 |
| `CDS Rec Page Id` | Integer |  | Dataverse kayıt sayfası numarası | 24 |
| `Deletion-Conflict Resolution` | Enum |  | Silme çakışmasının çözümü (0 Yok, 1 Kaydı geri getir, 2 Eşlemeyi sil) | 25 |
| `Update-Conflict Resolution` | Enum |  | Güncelleme çakışmasının çözümü (0 Yok, 1 Dış tablo güncellenir, 2 Dış tablodaki veri alınır) | 26 |
| `Uncouple Codeunit ID` | Integer |  | Eşlemeyi kaldıran codeunit numarası | 27 |
| `Coupling Codeunit ID` | Integer |  | Eşlemeyi yapan codeunit numarası | 28 |
| `Synch. After Bulk Coupling` | Boolean |  | Toplu eşlemeden sonra eşitle | 29 |
| `Dependency Filter` | Text | 250 | Bağlı eşlemeler süzgeci | 30 |
| `Create New in Case of No Match` | Boolean |  | Eşleşme yoksa yeni oluştur | 31 |
| `Type` | Enum |  | Tür (0 Dataverse, 7230 Kart verisi eşitleme) | 32 |
| `Disable Event Job Resch.` | Boolean |  | Olayla yeniden zamanlamayı kapat | 33 |
| `Multi Company Synch. Enabled` | Boolean |  | Çok şirketli eşitleme açık | 34 |
| `Table Caption` | Text | 250 | Tablo adı | 35 |
| `No. of Errors` | Integer |  | Hata sayısı; FlowField, SQL'de yok, kaynağı Integration Synch. Job | 98 |
| `No. of Skipped` | Integer |  | Atlanan kayıt sayısı; FlowField, SQL'de yok, kaynağı CRM Integration Record | 99 |
| `Full Sync is Running` | Boolean |  | Tam eşitleme çalışıyor | 100 |
| `Full Sync Session ID` | Integer |  | Tam eşitleme oturumu | 101 |
| `Last Full Sync Start DateTime` | DateTime |  | Son tam eşitlemenin başlama zamanı | 102 |
| `User Defined` | Boolean |  | Kullanıcı tanımlı | 103 |
| `Status` | Option |  | Durum (0 Açık, 1 Kapalı); Master Data Management eklentisi | 7235 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Table Config Template Code` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir; Table ID = Table ID |
| `Int. Tbl. Config Template Code` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir; Table ID = Integration Table ID |

## Integration Field Mapping

Dataverse/CRM alan eşlemeleri

> Tablo numarası 5336. SQL adı: Business Central'da `[ŞİRKET ADI$Integration Field Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Integration Field Mapping]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Integration Table Mapping Name` | Code | 20 | Entegrasyon tablosu eşlemesi adı | 2 |
| `Field No.` | Integer |  | Alan numarası | 3 |
| `Integration Table Field No.` | Integer |  | Karşı tablonun alan numarası | 4 |
| `Direction` | Option |  | Yön (0 Çift yönlü, 1 Karşı tabloya, 2 Karşı tablodan) | 6 |
| `Constant Value` | Text | 100 | Sabit değer | 7 |
| `Validate Field` | Boolean |  | Alanı doğrula | 8 |
| `Validate Integration Table Fld` | Boolean |  | Karşı alanı doğrula | 9 |
| `Clear Value on Failed Sync` | Boolean |  | Eşitleme başarısızsa değeri temizle | 10 |
| `Status` | Option |  | Durum (0 Açık, 1 Kapalı) | 11 |
| `Not Null` | Boolean |  | Boş olamaz | 12 |
| `Transformation Rule` | Code | 20 | Dönüştürme kuralı | 13 |
| `Transformation Direction` | Enum |  | Dönüştürme yönü (0 Dış tabloya, 1 Dış tablodan) | 14 |
| `Use For Match-Based Coupling` | Boolean |  | Alan eşleştirmesinde kullan | 15 |
| `Case-Sensitive Matching` | Boolean |  | Büyük/küçük harfe duyarlı | 16 |
| `Match Priority` | Integer |  | Eşleştirme önceliği | 17 |
| `Field Caption` | Text | 250 | Alan adı | 18 |
| `Integration Field Caption` | Text | 250 | Karşı alanın adı | 19 |
| `User Defined` | Boolean |  | Kullanıcı tanımlı | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Integration Table Mapping Name` | [`Integration Table Mapping`](#integration-table-mapping) | Name ile eşleşir |
| `Transformation Rule` | [`Transformation Rule`](#transformation-rule) | Code ile eşleşir |

## Integration Synch. Job

Eşitleme işlerinin sonuçları

> Tablo numarası 5338. SQL adı: Business Central'da `[ŞİRKET ADI$Integration Synch_ Job$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Integration Synch_ Job]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `Start Date/Time` | DateTime |  | Başlangıç zamanı | 2 |
| `Finish Date/Time` | DateTime |  | Bitiş zamanı | 3 |
| `Message` | Text | 250 | İleti | 4 |
| `Integration Table Mapping Name` | Code | 20 | Entegrasyon tablosu eşlemesi adı | 5 |
| `Inserted` | Integer |  | Eklenen kayıt sayısı | 6 |
| `Modified` | Integer |  | Değişen kayıt sayısı | 7 |
| `Deleted` | Integer |  | Silinen kayıt sayısı | 8 |
| `Unchanged` | Integer |  | Değişmeyen kayıt sayısı | 9 |
| `Skipped` | Integer |  | Atlanan kayıt sayısı | 10 |
| `Failed` | Integer |  | Başarısız kayıt sayısı | 11 |
| `Synch. Direction` | Option |  | Eşitleme yönü (0 Çift yönlü, 1 Karşı tabloya, 2 Karşı tablodan) | 12 |
| `Job Queue Log Entry No.` | Integer |  | İş kuyruğu günlük kaydı numarası | 13 |
| `Type` | Option |  | Tür (0 Eşitleme, 1 Eşleme kaldırma, 2 Eşleme) | 14 |
| `Uncoupled` | Integer |  | Eşlemesi kaldırılan kayıt sayısı | 15 |
| `Coupled` | Integer |  | Eşlenen kayıt sayısı | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Integration Table Mapping Name` | [`Integration Table Mapping`](#integration-table-mapping) | Name ile eşleşir |

## Integration Synch. Job Errors

Eşitleme hataları

> Tablo numarası 5339. SQL adı: Business Central'da `[ŞİRKET ADI$Integration Synch_ Job Errors$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Integration Synch_ Job Errors]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Integration Synch. Job ID` | Guid |  | Eşitleme işi numarası | 2 |
| `Source Record ID` | RecordId |  | Kaynak kaydın RecordID değeri | 3 |
| `Destination Record ID` | RecordId |  | Hedef kaydın RecordID değeri | 4 |
| `Message` | Text | 250 | İleti | 5 |
| `Date/Time` | DateTime |  | Tarih ve saat | 6 |
| `Exception Detail` | Blob |  | Hata ayrıntısı | 7 |
| `Error Message` | Text | 2048 | Hata iletisi | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Integration Synch. Job ID` | [`Integration Synch. Job`](#integration-synch-job) | ID ile eşleşir |

## CRM Integration Record

Business Central kaydı ile Dataverse kaydının bağı

> Tablo numarası 5331. SQL adı: Business Central'da `[ŞİRKET ADI$CRM Integration Record$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$CRM Integration Record]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Field Service Integration `$1ba1031e-eae9-4f20-b9d2-d19b6d1e3f29`.

**Birincil anahtar:** `CRM ID`, `Integration ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `CRM ID` | Guid |  | Dataverse kaydının GUID değeri | 2 |
| `Integration ID` | Guid |  | Business Central kaydının SystemId değeri | 3 |
| `Last Synch. Modified On` | DateTime |  | Eşitlenen son değişiklik zamanı | 4 |
| `Last Synch. CRM Modified On` | DateTime |  | Dataverse'te eşitlenen son değişiklik zamanı | 5 |
| `Table ID` | Integer |  | Tablo numarası | 6 |
| `Last Synch. Result` | Option |  | Son eşitleme sonucu (0 boş, 1 Başarılı, 2 Başarısız) | 7 |
| `Last Synch. CRM Result` | Option |  | Dataverse yönündeki son eşitleme sonucu (0 boş, 1 Başarılı, 2 Başarısız) | 8 |
| `Last Synch. Job ID` | Guid |  | Son eşitleme işi numarası | 9 |
| `Last Synch. CRM Job ID` | Guid |  | Dataverse yönündeki son eşitleme işi | 10 |
| `Skipped` | Boolean |  | Eşitlemede atlanıyor | 11 |
| `Statistics Uploaded` | Boolean |  | İstatistikler gönderildi | 13 |
| `Archived Sales Order` | Boolean |  | Arşivlenmiş satış siparişi | 14 |
| `Archived Sales Order Updated` | Boolean |  | Arşivlenmiş satış siparişi güncellendi | 15 |
| `Archived Service Order` | Boolean |  | Arşivlenmiş servis siparişi; Field Service Integration eklentisi | 12000 |

## CRM Option Mapping

Business Central kodu ile Dataverse seçenek değerinin eşlemesi

> Tablo numarası 5334. SQL adı: Business Central'da `[ŞİRKET ADI$CRM Option Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$CRM Option Mapping]`.

**Birincil anahtar:** `Record ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 1 |
| `Option Value` | Integer |  | Seçenek değeri | 2 |
| `Table ID` | Integer |  | Tablo numarası | 3 |
| `Integration Table ID` | Integer |  | Karşı (Dataverse) tablo numarası | 4 |
| `Integration Field ID` | Integer |  | Karşı tablonun alan numarası | 5 |
| `Option Value Caption` | Text | 250 | Seçenek değerinin adı | 6 |
| `Last Synch. Result` | Option |  | Son eşitleme sonucu (0 boş, 1 Başarılı, 2 Başarısız) | 7 |
| `Skipped` | Boolean |  | Eşitlemede atlanıyor | 8 |
| `Last Synch. Job ID` | Guid |  | Son eşitleme işi numarası | 9 |
| `Last Synch. CRM Result` | Option |  | Dataverse yönündeki son eşitleme sonucu (0 boş, 1 Başarılı, 2 Başarısız) | 10 |
| `Last Synch. CRM Job ID` | Guid |  | Dataverse yönündeki son eşitleme işi | 11 |
| `Last Synch. Modified On` | DateTime |  | Eşitlenen son değişiklik zamanı | 12 |

## CRM Full Synch. Review Line

İlk tam eşitlemenin tablo bazında durumu

> Tablo numarası 5373. SQL adı: Business Central'da `[ŞİRKET ADI$CRM Full Synch_ Review Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$CRM Full Synch_ Review Line]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 20 | Ad | 1 |
| `Dependency Filter` | Text | 250 | Bağlı eşlemeler süzgeci | 2 |
| `Session ID` | Integer |  | Oturum numarası | 3 |
| `To Int. Table Job ID` | Guid |  | Karşı tabloya eşitleme işi | 4 |
| `To Int. Table Job Status` | Option |  | Karşı tabloya eşitleme durumu (0 boş, 1 Başarılı, 2 İşlemde, 3 Hata) | 5 |
| `From Int. Table Job ID` | Guid |  | Karşı tablodan eşitleme işi | 6 |
| `From Int. Table Job Status` | Option |  | Karşı tablodan eşitleme durumu (0 boş, 1 Başarılı, 2 İşlemde, 3 Hata) | 7 |
| `Direction` | Option |  | Yön (0 Çift yönlü, 1 Dış tabloya, 2 Dış tablodan) | 8 |
| `Job Queue Entry ID` | Guid |  | İş kuyruğu kaydı | 9 |
| `Job Queue Entry Status` | Option |  | İş kuyruğu kaydının durumu (0 boş, 1 Hazır, 2 İşlemde, 3 Hata, 4 Beklemede, 5 Bitti, 6 Hareketsizlik nedeniyle beklemede, 7 Bekliyor) | 10 |
| `Initial Synch Recommendation` | Option |  | Önerilen ilk eşitleme yöntemi (0 Tam eşitleme, 1 Kayıtları eşle, 2 Şu an eşitlenecek kayıt yok, 3 Bağımlılık karşılanmadı) | 13 |
| `Multi Company Synch. Enabled` | Boolean |  | Çok şirketli eşitleme açık | 34 |

## CRM Synch Status

Dynamics 365 Sales eşitlemesinin son durumu

> Tablo numarası 5328. SQL adı: Business Central'da `[ŞİRKET ADI$CRM Synch Status$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$CRM Synch Status]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Last Update Invoice Entry No.` | Integer |  | Son işlenen fatura hareketi numarası | 2 |
| `Last Cust Contact Link Update` | DateTime |  | Müşteri-kişi bağının son güncellenme zamanı | 3 |
| `Cust. Statistics Synch. Time` | DateTime |  | Müşteri istatistiklerinin eşitlenme zamanı | 4 |
| `Item Availability Synch. Time` | DateTime |  | Stok kullanılabilirliğinin eşitlenme zamanı | 5 |

## CDS Coupled Business Unit

Şirketin eşlendiği Dataverse iş birimi

> Tablo numarası 7201. SQL adı: Business Central'da `[CDS Coupled Business Unit$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[CDS Coupled Business Unit]`.

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Company Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Company Id` | Guid |  | Dataverse'teki şirket kaydının kimliği | 1 |
| `Business Unit Id` | Guid |  | İş birimi kaydının SystemId değeri | 2 |

## Table Config Template

Eşitlemede bu tarafta kullanılacak şablonlar

> Tablo numarası 5325. SQL adı: Business Central'da `[ŞİRKET ADI$Table Config Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Table Config Template]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Integration Table Mapping Name` | Code | 20 | Entegrasyon tablosu eşlemesi adı | 2 |
| `Table ID` | Integer |  | Tablo numarası | 3 |
| `Table Config Template Code` | Code | 10 | Bu taraftaki kayıt şablonu | 4 |
| `Integration Table Filter` | Blob |  | Karşı tablo adı süzgeci | 5 |
| `Priority` | Integer |  | Öncelik | 6 |
| `Integration Table ID` | Integer |  | Karşı (Dataverse) tablo numarası | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Integration Table Mapping Name` | [`Integration Table Mapping`](#integration-table-mapping) | Name ile eşleşir |
| `Table Config Template Code` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir; Table ID = Table ID |

## Int. Table Config Template

Eşitlemede karşı tarafta kullanılacak şablonlar

> Tablo numarası 5326. SQL adı: Business Central'da `[ŞİRKET ADI$Int_ Table Config Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Int_ Table Config Template]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Integration Table Mapping Name` | Code | 20 | Entegrasyon tablosu eşlemesi adı | 2 |
| `Integration Table ID` | Integer |  | Karşı (Dataverse) tablo numarası | 3 |
| `Int. Tbl. Config Template Code` | Code | 10 | Karşı taraftaki kayıt şablonu | 4 |
| `Table Filter` | Blob |  | Tablo adı süzgeci | 5 |
| `Priority` | Integer |  | Öncelik | 6 |
| `Table ID` | Integer |  | Tablo numarası | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Integration Table Mapping Name` | [`Integration Table Mapping`](#integration-table-mapping) | Name ile eşleşir |
| `Int. Tbl. Config Template Code` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir; Table ID = Integration Table ID |

## Man. Integration Table Mapping

Elle tanımlanan tablo eşlemeleri

> Tablo numarası 5380. SQL adı: Business Central'da `[ŞİRKET ADI$Man_ Integration Table Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Man_ Integration Table Mapping]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 20 | Ad | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Integration Table ID` | Integer |  | Karşı (Dataverse) tablo numarası | 3 |
| `Integration Table UID` | Integer |  | Karşı tablonun anahtar alanı | 4 |
| `Int. Tbl. Modified On Id` | Integer |  | Karşı tablonun değişiklik zamanı alanı | 5 |
| `Sync Only Coupled Records` | Boolean |  | Yalnızca eşlenmiş kayıtları eşitle | 6 |
| `Direction` | Option |  | Yön (0 Çift yönlü, 1 Karşı tabloya, 2 Karşı tablodan) | 7 |
| `Table Filter` | Blob |  | Tablo adı süzgeci | 10 |
| `Integration Table Filter` | Blob |  | Karşı tablo adı süzgeci | 11 |

## Man. Int. Field Mapping

Elle tanımlanan alan eşlemeleri

> Tablo numarası 5384. SQL adı: Business Central'da `[ŞİRKET ADI$Man_ Int_ Field Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Man_ Int_ Field Mapping]`.

**Birincil anahtar:** `Name`, `Table Field No.`, `Integration Table Field No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 20 | Ad | 5 |
| `Table Field No.` | Integer |  | Tablodaki alan numarası | 10 |
| `Table Field Caption` | Text | 80 | Tablodaki alanın adı | 20 |
| `Integration Table Field No.` | Integer |  | Karşı tablonun alan numarası | 30 |
| `Int. Table Field Caption` | Text | 80 | Karşı tablodaki alanın başlığı | 40 |
| `Integration Table Field Name` | Text | 80 | Karşı tablodaki alanın adı | 41 |
| `Direction` | Option |  | Yön (0 Çift yönlü, 1 Karşı tabloya, 2 Karşı tablodan) | 50 |
| `Const Value` | Text | 50 | Sabit değer | 60 |
| `Validate Field` | Boolean |  | Alanı doğrula | 70 |
| `Validate Integr. Table Field` | Boolean |  | Karşı alanı doğrula | 80 |
| `Transformation Rule` | Code | 20 | Dönüştürme kuralı | 90 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Transformation Rule` | [`Transformation Rule`](#transformation-rule) | Code ile eşleşir |

## Power BI Context Settings

Sayfada kullanıcının seçtiği Power BI öğesi

> Tablo numarası 6314. SQL adı: Business Central'da `[ŞİRKET ADI$Power BI Context Settings$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Power BI Context Settings]`.

**Birincil anahtar:** `UserSID`, `Context`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `UserSID` | Guid |  | Kullanıcının GUID değeri | 1 |
| `Context` | Text | 50 | Bağlam | 2 |
| `SelectedElementId` | Text | 2048 | Seçilen öğenin kimliği | 10 |
| `SelectedElementType` | Enum |  | Seçilen öğenin türü (10 Çalışma alanı, 20 Rapor, 25 Rapor görseli, 30 Pano, 35 Pano kutucuğu) | 11 |
| `LockToSelectedElement` | Boolean |  | Seçilen öğeye sabitle | 20 |

## Power BI Displayed Element

Sayfada gösterilebilen Power BI rapor ve panoları

> Tablo numarası 6312. SQL adı: Business Central'da `[ŞİRKET ADI$Power BI Displayed Element$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Power BI Displayed Element]`.

**Birincil anahtar:** `UserSID`, `Context`, `ElementId`, `ElementType`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `UserSID` | Guid |  | Kullanıcının GUID değeri | 1 |
| `Context` | Text | 50 | Bağlam | 2 |
| `ElementId` | Text | 2048 | Öğe kimliği | 3 |
| `ElementType` | Enum |  | Öğe türü (10 Çalışma alanı, 20 Rapor, 25 Rapor görseli, 30 Pano, 35 Pano kutucuğu) | 4 |
| `ElementName` | Text | 200 | Öğe adı | 10 |
| `ElementEmbedUrl` | Text | 2048 | Öğenin gömme adresi | 11 |
| `WorkspaceID` | Guid |  | Çalışma alanı kimliği | 20 |
| `WorkspaceName` | Text | 200 | Çalışma alanı adı | 21 |
| `ReportPage` | Text | 200 | Rapor sayfası | 50 |
| `ShowPanesInNormalMode` | Boolean |  | Olağan görünümde bölmeleri göster | 51 |
| `ShowPanesInExpandedMode` | Boolean |  | Genişletilmiş görünümde bölmeleri göster | 52 |

## Power BI Report Uploads

Hazır Power BI raporlarının yüklenme durumu

> Tablo numarası 6307. SQL adı: Business Central'da `[ŞİRKET ADI$Power BI Report Uploads$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Power BI Report Uploads]`.

**Birincil anahtar:** `PBIX BLOB ID`, `User ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `PBIX BLOB ID` | Guid |  | PBIX dosyasının kimliği | 1 |
| `Uploaded Report ID` | Guid |  | Yüklenen raporun kimliği | 2 |
| `User ID` | Guid |  | Kullanıcı | 3 |
| `Import ID` | Guid |  | Yükleme işleminin kimliği | 4 |
| `Deployed Version` | Integer |  | Yüklenen sürüm | 5 |
| `Retry After` | DateTime |  | Yeniden deneme zamanı | 9 |
| `IsGP` | Boolean |  | GP raporu mu | 11 |
| `Report Embed Url` | Text | 2048 | Raporun gömme adresi | 20 |
| `Report Upload Status` | Enum |  | Rapor yükleme durumu (0 Başlamadı, 5 Aktarım başladı, 10 Aktarım bitti, 15 Parametreler güncellendi, 20 Veri yenilendi, 50 Tamamlandı, 100 Başarısız, 200 Atlandı, 300 Silinecek) | 23 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |

## Power BI Deployment

Power BI'a yüklenen hazır raporlar

> Tablo numarası 6316. SQL adı: Business Central'da `[ŞİRKET ADI$Power BI Deployment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Power BI Deployment]`.

**Birincil anahtar:** `Report Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Report Id` | Enum |  | Rapor kimliği (6287 Sürdürülebilirlik, 8101 Abonelik faturalama, 36950 Finans, 36951 Satış, 36952 Alış, 36953 Stok, 36954 Stok değerleme, 36955 Üretim, 36956 Projeler) | 1 |
| `Import ID` | Guid |  | Yükleme işleminin kimliği | 2 |
| `Uploaded Report ID` | Guid |  | Yüklenen raporun kimliği | 3 |
| `Report Embed Url` | Text | 2048 | Raporun gömme adresi | 4 |
| `Dataset Id` | Text | 200 | Veri kümesi kimliği | 5 |
| `Deployed Version` | Integer |  | Yüklenen sürüm | 6 |
| `Retry After` | DateTime |  | Yeniden deneme zamanı | 7 |
| `Uploaded Report Name` | Text | 200 | Yüklenen raporun adı | 8 |
| `Power BI Workspace Id` | Guid |  | Power BI çalışma alanı kimliği | 9 |
| `Deployed Workspace Name` | Text | 200 | Yüklendiği çalışma alanının adı | 10 |

## Power BI Customer Reports

Şirketin eklediği Power BI rapor dosyaları

> Tablo numarası 6310. SQL adı: Business Central'da `[ŞİRKET ADI$Power BI Customer Reports$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Power BI Customer Reports]`.

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Guid |  | Kayıt kimliği (GUID) | 1 |
| `Blob File` | Blob |  | PBIX dosyası | 2 |
| `Name` | Text | 200 | Ad | 3 |
| `Version` | Integer |  | Sürüm | 4 |

## Tenant Web Service OData

Web servisinin OData seçim ve süzgeç ifadeleri

> Tablo numarası 6710. SQL adı: `[Tenant Web Service OData$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `TenantWebServiceID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `TenantWebServiceID` | RecordId |  | Web servisi kaydının kimliği | 1 |
| `ODataSelectClause` | Blob |  | OData seçim ifadesi | 2 |
| `ODataFilterClause` | Blob |  | OData süzgeç ifadesi | 3 |
| `ODataV4FilterClause` | Blob |  | OData v4 süzgeç ifadesi | 4 |

## Tenant Web Service Columns

Web servisinde yayımlanan sütunlar

> Tablo numarası 6711. SQL adı: `[Tenant Web Service Columns$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Entry ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry ID` | Integer |  | Kayıt numarası | 1 |
| `Data Item` | Integer |  | Veri öğesi numarası | 2 |
| `Field Number` | Integer |  | Alan numarası | 3 |
| `Field Name` | Text | 250 | Alan adı | 4 |
| `TenantWebServiceID` | RecordId |  | Web servisi kaydının kimliği | 5 |
| `Data Item Caption` | Text | 250 | Veri öğesi adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 6 |
| `Include` | Boolean |  | Dahil et | 7 |
| `Field Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 8 |

## Tenant Web Service Filter

Web servisinin süzgeçleri

> Tablo numarası 6712. SQL adı: `[Tenant Web Service Filter$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Entry ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry ID` | Integer |  | Kayıt numarası | 1 |
| `Filter` | Blob |  | Süzgeç | 2 |
| `TenantWebServiceID` | RecordId |  | Web servisi kaydının kimliği | 3 |
| `Data Item` | Integer |  | Veri öğesi numarası | 4 |
