# Sistem, Onay ve Entegrasyon Modülü

[← Ana sayfa](../README.md) · 54 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`User Setup`](#user-setup) | Kullanıcı ayarları: kayıt tarihi aralığı, onay limitleri, temsilci kodu | 32 |
| [`Approval Entry`](#approval-entry) | Onay istekleri | 31 |
| [`Posted Approval Entry`](#posted-approval-entry) | Kaydedilmiş belgelerin onay geçmişi | 28 |
| [`Approval Comment Line`](#approval-comment-line) | Onay yorumları | 9 |
| [`Posted Approval Comment Line`](#posted-approval-comment-line) | Kaydedilmiş belgelerin onay yorumları | 7 |
| [`Restricted Record`](#restricted-record) | Onay bitene kadar kullanımı kısıtlanan kayıtlar | 3 |
| [`Workflow`](#workflow) | İş akışları | 5 |
| [`Workflow Step`](#workflow-step) | İş akışının adımları | 10 |
| [`Workflow Step Instance`](#workflow-step-instance) | Çalışan iş akışlarının adımları | 19 |
| [`Workflow Event`](#workflow-event) | İş akışı olayları | 7 |
| [`Workflow Response`](#workflow-response) | İş akışı yanıtları | 5 |
| [`Workflow User Group`](#workflow-user-group) | İş akışı kullanıcı grupları | 2 |
| [`Workflow User Group Member`](#workflow-user-group-member) | İş akışı kullanıcı grubunun üyeleri | 3 |
| [`Notification Entry`](#notification-entry) | Gönderilmeyi bekleyen bildirimler | 10 |
| [`Notification Setup`](#notification-setup) | Bildirim ayarları | 4 |
| [`Job Queue Entry`](#job-queue-entry) | İş kuyruğundaki zamanlanmış işler | 48 |
| [`Job Queue Log Entry`](#job-queue-log-entry) | İş kuyruğu çalışma günlüğü | 19 |
| [`Job Queue Category`](#job-queue-category) | İş kuyruğu kategorileri | 4 |
| [`Change Log Setup`](#change-log-setup) | Değişiklik günlüğü ayarı (tek satır) | 2 |
| [`Change Log Setup (Table)`](#change-log-setup-table) | Değişikliği izlenecek tablolar | 6 |
| [`Change Log Setup (Field)`](#change-log-setup-field) | Değişikliği izlenecek alanlar | 9 |
| [`Change Log Entry`](#change-log-entry) | Değişiklik günlüğü: kim, ne zaman, neyi değiştirdi | 27 |
| [`Activity Log`](#activity-log) | Arka plan işlemlerinin günlüğü | 10 |
| [`Error Message`](#error-message) | Hata iletileri | 19 |
| [`Error Message Register`](#error-message-register) | Hata iletisi defteri | 7 |
| [`Incoming Document`](#incoming-document) | Gelen belgeler (satıcı faturası taramaları vb.) | 47 |
| [`Incoming Document Attachment`](#incoming-document-attachment) | Gelen belgelerin dosyaları | 22 |
| [`Document Attachment`](#document-attachment) | Kart ve belgelere eklenen dosyalar | 19 |
| [`Email Message`](#email-message) | E-posta iletileri | 8 |
| [`Email Outbox`](#email-outbox) | Gönderilmeyi bekleyen e-postalar | 17 |
| [`Sent Email`](#sent-email) | Gönderilen e-postalar | 9 |
| [`Email Scenario`](#email-scenario) | E-posta senaryosuna göre gönderen hesap | 3 |
| [`Email Recipient`](#email-recipient) | E-posta alıcıları | 3 |
| [`Config. Package`](#config-package) | Yapılandırma paketleri (RapidStart, veri aktarma) | 13 |
| [`Config. Package Table`](#config-package-table) | Yapılandırma paketinin tabloları | 28 |
| [`Config. Package Field`](#config-package-field) | Yapılandırma paketinin alanları | 17 |
| [`Config. Template Header`](#config-template-header) | Veri şablonu başlıkları | 8 |
| [`Config. Template Line`](#config-template-line) | Veri şablonu satırları | 16 |
| [`Data Exch. Def`](#data-exch-def) | Veri alışverişi tanımları (banka dosyası, e-belge) | 17 |
| [`Data Exch.`](#data-exch) | Çalıştırılan veri alışverişleri | 8 |
| [`Data Exch. Field`](#data-exch-field) | Okunan dosyanın alan değerleri | 9 |
| [`Data Exch. Column Def`](#data-exch-column-def) | Dosya sütunlarının tanımı | 19 |
| [`Data Exch. Field Mapping`](#data-exch-field-mapping) | Dosya sütunu ile tablo alanı eşlemesi | 16 |
| [`Integration Table Mapping`](#integration-table-mapping) | Dataverse/CRM tablo eşlemeleri | 26 |
| [`Integration Field Mapping`](#integration-field-mapping) | Dataverse/CRM alan eşlemeleri | 19 |
| [`Integration Synch. Job`](#integration-synch-job) | Eşitleme işlerinin sonuçları | 16 |
| [`Integration Synch. Job Errors`](#integration-synch-job-errors) | Eşitleme hataları | 8 |
| [`CRM Integration Record`](#crm-integration-record) | Business Central kaydı ile Dataverse kaydının bağı | 13 |
| [`User Task`](#user-task) | Kullanıcı görevleri | 20 |
| [`User Task Group`](#user-task-group) | Görev atanan kullanıcı grupları | 2 |
| [`AAD Application`](#aad-application) | API'ye erişen Microsoft Entra uygulamaları | 8 |
| [`Retention Period`](#retention-period) | Veri saklama süreleri | 4 |
| [`Retention Policy Setup`](#retention-policy-setup) | Tablolara göre veri saklama kuralları | 11 |
| [`Retention Policy Setup Line`](#retention-policy-setup-line) | Veri saklama kuralının ayrıntı satırları | 13 |

## User Setup

Kullanıcı ayarları: kayıt tarihi aralığı, onay limitleri, temsilci kodu

> Tablo numarası 91. SQL adı: Business Central'da `[ŞİRKET ADI$User Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$User Setup]`.

**Birincil anahtar:** `User ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Code | 50 | Kullanıcı | 1 |
| `Allow Posting From` | Date |  | Kayda izin verilen ilk tarih | 2 |
| `Allow Posting To` | Date |  | Kayda izin verilen son tarih | 3 |
| `Register Time` | Boolean |  | Kullanıcı süresini kaydet | 4 |
| `Allow Deferral Posting From` | Date |  | Erteleme kaydına izin verilen ilk tarih | 5 |
| `Allow Deferral Posting To` | Date |  | Erteleme kaydına izin verilen son tarih | 6 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 10 |
| `Approver ID` | Code | 50 | Onaylayacak kullanıcı | 11 |
| `Sales Amount Approval Limit` | Integer |  | Satış onay limiti | 12 |
| `Purchase Amount Approval Limit` | Integer |  | Alış onay limiti | 13 |
| `Unlimited Sales Approval` | Boolean |  | Satışta sınırsız onay | 14 |
| `Unlimited Purchase Approval` | Boolean |  | Alışta sınırsız onay | 15 |
| `Substitute` | Code | 50 | Vekil kullanıcı | 16 |
| `E-Mail` | Text | 100 | E-posta | 17 |
| `Phone No.` | Text | 30 | Telefon | 18 |
| `Request Amount Approval Limit` | Integer |  | Talep onay limiti | 19 |
| `Unlimited Request Approval` | Boolean |  | Talepte sınırsız onay | 20 |
| `Approval Administrator` | Boolean |  | Onay yöneticisi | 21 |
| `Allow VAT Date From` | Date |  | KDV tarihine izin verilen ilk gün | 22 |
| `Allow VAT Date To` | Date |  | KDV tarihine izin verilen son gün | 23 |
| `License Type` | Option |  | Lisans türü; FlowField, SQL'de yok, kaynağı User | 31 |
| `Sales Invoice Posting Policy` | Enum |  | Satış faturası kayıt kuralı (0 İzinli, 1 Yasak, 2 Zorunlu) | 80 |
| `Purch. Invoice Posting Policy` | Enum |  | Satınalma faturası kayıt kuralı (0 İzinli, 1 Yasak, 2 Zorunlu) | 90 |
| `Time Sheet Admin.` | Boolean |  | Zaman çizelgesi yöneticisi | 950 |
| `Allow FA Posting From` | Date |  | Duran varlık kaydına izin verilen ilk tarih | 5600 |
| `Allow FA Posting To` | Date |  | Duran varlık kaydına izin verilen son tarih | 5601 |
| `Sales Resp. Ctr. Filter` | Code | 10 | Satış sorumluluk merkezi süzgeci | 5700 |
| `Purchase Resp. Ctr. Filter` | Code | 10 | Satınalma sorumluluk merkezi süzgeci | 5701 |
| `Service Resp. Ctr. Filter` | Code | 10 | Servis sorumluluk merkezi süzgeci | 5900 |
| `Service Invoice Posting Policy` | Enum |  | Servis faturası kayıt kuralı (0 İzinli, 1 Yasak, 2 Zorunlu) | 5980 |
| `Allow Posting From DateFormula` | DateFormula |  | İzin verilen ilk tarih formülü | 5991 |
| `Allow Posting To DateFormula` | DateFormula |  | İzin verilen son tarih formülü | 5992 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Approver ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Substitute` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Sales Resp. Ctr. Filter` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Purchase Resp. Ctr. Filter` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Service Resp. Ctr. Filter` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |

## Approval Entry

Onay istekleri

> Tablo numarası 454. SQL adı: Business Central'da `[ŞİRKET ADI$Approval Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Approval Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 boş, 7 Ödeme) | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Sequence No.` | Integer |  | Sıra numarası | 4 |
| `Approval Code` | Code | 20 | Onay kodu | 5 |
| `Sender ID` | Code | 50 | Onaya gönderen kullanıcı | 6 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 7 |
| `Approver ID` | Code | 50 | Onaylayacak kullanıcı | 8 |
| `Status` | Enum |  | Durum (0 Oluşturuldu, 1 Açık, 2 İptal edildi, 3 Reddedildi, 4 Onaylandı, 5 boş) | 9 |
| `Date-Time Sent for Approval` | DateTime |  | Onaya gönderme zamanı | 10 |
| `Last Date-Time Modified` | DateTime |  | Son değişiklik zamanı | 11 |
| `Last Modified By User ID` | Code | 50 | Son değiştiren kullanıcı | 12 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Approval Comment Line | 13 |
| `Due Date` | Date |  | Vade tarihi | 14 |
| `Amount` | Decimal |  | Tutar | 15 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 16 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 17 |
| `Approval Type` | Enum |  | Onay türü (0 İş akışı kullanıcı grubu, 1 Satış/satınalma temsilcisi, 2 Onaylayan) | 18 |
| `Limit Type` | Enum |  | Limit türü (0 Onay limitleri, 1 Kredi limitleri, 2 Talep limitleri, 3 Limitsiz) | 19 |
| `Available Credit Limit (LCY)` | Decimal |  | Kullanılabilir kredi limiti, yerel para biriminde | 20 |
| `Pending Approvals` | Integer |  | Bekleyen onay sayısı; FlowField, SQL'de yok, kaynağı Approval Entry | 21 |
| `Record ID to Approve` | RecordId |  | Onaylanacak kaydın RecordID değeri | 22 |
| `Delegation Date Formula` | DateFormula |  | Devretme süresi formülü | 23 |
| `Number of Approved Requests` | Integer |  | Onaylanan istek sayısı; FlowField, SQL'de yok, kaynağı Approval Entry | 26 |
| `Number of Rejected Requests` | Integer |  | Reddedilen istek sayısı; FlowField, SQL'de yok, kaynağı Approval Entry | 27 |
| `Entry No.` | Integer |  | Kayıt numarası | 29 |
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 30 |
| `Related to Change` | Boolean |  | Değişiklik isteğiyle ilgili; FlowField, SQL'de yok, kaynağı Workflow - Record Change | 31 |
| `Approver Full Name` | Text | 80 | Onaylayanın tam adı; FlowField, SQL'de yok, kaynağı User | 32 |
| `Sender Full Name` | Text | 80 | Gönderenin tam adı; FlowField, SQL'de yok, kaynağı User | 33 |
| `Salespers./Purch. Name` | Text | 80 | Satış/satınalma temsilcisi adı; FlowField, SQL'de yok, kaynağı Salesperson/Purchaser | 34 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Posted Approval Entry

Kaydedilmiş belgelerin onay geçmişi

> Tablo numarası 456. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Approval Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Approval Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Sequence No.` | Integer |  | Sıra numarası | 4 |
| `Approval Code` | Code | 20 | Onay kodu | 5 |
| `Sender ID` | Code | 50 | Onaya gönderen kullanıcı | 6 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 7 |
| `Approver ID` | Code | 50 | Onaylayacak kullanıcı | 8 |
| `Status` | Enum |  | Durum (0 Oluşturuldu, 1 Açık, 2 İptal edildi, 3 Reddedildi, 4 Onaylandı, 5 boş) | 9 |
| `Date-Time Sent for Approval` | DateTime |  | Onaya gönderme zamanı | 10 |
| `Last Date-Time Modified` | DateTime |  | Son değişiklik zamanı | 11 |
| `Last Modified By ID` | Code | 50 | Son değiştiren kullanıcı | 12 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Posted Approval Comment Line | 13 |
| `Due Date` | Date |  | Vade tarihi | 14 |
| `Amount` | Decimal |  | Tutar | 15 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 16 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 17 |
| `Approval Type` | Enum |  | Onay türü (0 İş akışı kullanıcı grubu, 1 Satış/satınalma temsilcisi, 2 Onaylayan) | 18 |
| `Limit Type` | Enum |  | Limit türü (0 Onay limitleri, 1 Kredi limitleri, 2 Talep limitleri, 3 Limitsiz) | 19 |
| `Available Credit Limit (LCY)` | Decimal |  | Kullanılabilir kredi limiti, yerel para biriminde | 20 |
| `Posted Record ID` | RecordId |  | Kaydedilen belgenin RecordID değeri | 22 |
| `Delegation Date Formula` | DateFormula |  | Devretme süresi formülü | 23 |
| `Number of Approved Requests` | Integer |  | Onaylanan istek sayısı | 26 |
| `Number of Rejected Requests` | Integer |  | Reddedilen istek sayısı | 27 |
| `Iteration No.` | Integer |  | Yineleme numarası | 28 |
| `Entry No.` | Integer |  | Kayıt numarası | 29 |
| `Approver Full Name` | Text | 80 | Onaylayanın tam adı; FlowField, SQL'de yok, kaynağı User | 32 |
| `Sender Full Name` | Text | 80 | Gönderenin tam adı; FlowField, SQL'de yok, kaynağı User | 33 |
| `Salespers./Purch. Name` | Text | 80 | Satış/satınalma temsilcisi adı; FlowField, SQL'de yok, kaynağı Salesperson/Purchaser | 34 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Approval Comment Line

Onay yorumları

> Tablo numarası 455. SQL adı: Business Central'da `[ŞİRKET ADI$Approval Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Approval Comment Line]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 boş, 7 Ödeme) | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `User ID` | Code | 50 | Kullanıcı | 5 |
| `Date and Time` | DateTime |  | Tarih ve saat | 6 |
| `Comment` | Text | 80 | Yorum | 7 |
| `Record ID to Approve` | RecordId |  | Onaylanacak kaydın RecordID değeri | 8 |
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 9 |

## Posted Approval Comment Line

Kaydedilmiş belgelerin onay yorumları

> Tablo numarası 457. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Approval Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Approval Comment Line]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `User ID` | Code | 50 | Kullanıcı | 5 |
| `Date and Time` | DateTime |  | Tarih ve saat | 6 |
| `Comment` | Text | 80 | Yorum | 7 |
| `Posted Record ID` | RecordId |  | Kaydedilen belgenin RecordID değeri | 8 |

## Restricted Record

Onay bitene kadar kullanımı kısıtlanan kayıtlar

> Tablo numarası 1550. SQL adı: Business Central'da `[ŞİRKET ADI$Restricted Record$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Restricted Record]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | BigInteger |  | Kimlik numarası | 1 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 2 |
| `Details` | Text | 250 | Ayrıntı | 3 |

## Workflow

İş akışları

> Tablo numarası 1501. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Enabled` | Boolean |  | Etkin | 3 |
| `Template` | Boolean |  | Şablon mu | 4 |
| `Category` | Code | 20 | Kategori | 5 |

## Workflow Step

İş akışının adımları

> Tablo numarası 1502. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Step$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Step]`.

**Birincil anahtar:** `Workflow Code`, `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Adım numarası | 1 |
| `Workflow Code` | Code | 20 | İş akışı kodu | 2 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Entry Point` | Boolean |  | Başlangıç adımı mı | 9 |
| `Previous Workflow Step ID` | Integer |  | Önceki adım numarası | 11 |
| `Next Workflow Step ID` | Integer |  | Sonraki adım numarası | 12 |
| `Type` | Option |  | Tür | 13 |
| `Function Name` | Code | 128 | İşlev adı | 14 |
| `Argument` | Guid |  | Adım bağımsız değişkeni (GUID) | 15 |
| `Sequence No.` | Integer |  | Sıra numarası | 16 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Workflow Code` | [`Workflow`](#workflow) | Code ile eşleşir |
| `Previous Workflow Step ID` | [`Workflow Step`](#workflow-step) | ID ile eşleşir; Workflow Code = Workflow Code |
| `Next Workflow Step ID` | [`Workflow Step`](#workflow-step) | ID ile eşleşir; Workflow Code = Workflow Code |
| `Function Name` | [`Workflow Event`](#workflow-event) | Function Name ile eşleşir; Type = Event iken |
| `Function Name` | [`Workflow Response`](#workflow-response) | Function Name ile eşleşir; Type = Response iken |
| `Function Name` | [`Workflow`](#workflow) | Code ile eşleşir; Type = Sub-Workflow iken |

## Workflow Step Instance

Çalışan iş akışlarının adımları

> Tablo numarası 1504. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Step Instance$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Step Instance]`.

**Birincil anahtar:** `ID`, `Workflow Code`, `Workflow Step ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `Workflow Code` | Code | 20 | İş akışı kodu | 2 |
| `Workflow Step ID` | Integer |  | İş akışı adımı numarası | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Entry Point` | Boolean |  | Başlangıç adımı mı | 9 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 11 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 12 |
| `Created By User ID` | Code | 50 | Oluşturan kullanıcı | 13 |
| `Last Modified Date-Time` | DateTime |  | Son değişiklik zamanı | 14 |
| `Last Modified By User ID` | Code | 50 | Son değiştiren kullanıcı | 15 |
| `Status` | Option |  | Durum (0 Etkin değil, 1 Etkin, 2 Tamamlandı, 3 Yok sayıldı, 4 İşleniyor) | 17 |
| `Previous Workflow Step ID` | Integer |  | Önceki adım numarası | 18 |
| `Next Workflow Step ID` | Integer |  | Sonraki adım numarası | 19 |
| `Type` | Option |  | Tür (0 Olay, 1 Yanıt) | 21 |
| `Function Name` | Code | 128 | İşlev adı | 22 |
| `Argument` | Guid |  | Adım bağımsız değişkeni (GUID) | 23 |
| `Original Workflow Code` | Code | 20 | İlk iş akışı kodu | 30 |
| `Original Workflow Step ID` | Integer |  | İlk iş akışı adımı numarası | 31 |
| `Sequence No.` | Integer |  | Sıra numarası | 32 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Workflow Code` | [`Workflow Step`](#workflow-step) | Workflow Code ile eşleşir |
| `Workflow Step ID` | [`Workflow Step`](#workflow-step) | ID ile eşleşir; Workflow Code = Workflow Code |
| `Function Name` | [`Workflow Event`](#workflow-event) | Function Name ile eşleşir; Type = Event iken |
| `Function Name` | [`Workflow Response`](#workflow-response) | Function Name ile eşleşir; Type = Response iken |
| `Original Workflow Code` | [`Workflow Step`](#workflow-step) | Workflow Code ile eşleşir |
| `Original Workflow Step ID` | [`Workflow Step`](#workflow-step) | ID ile eşleşir; Workflow Code = Original Workflow Code |

## Workflow Event

İş akışı olayları

> Tablo numarası 1520. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Event$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Event]`.

**Birincil anahtar:** `Function Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Function Name` | Code | 128 | İşlev adı | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Request Page ID` | Integer |  | İstek sayfası numarası | 4 |
| `Dynamic Req. Page Entity Name` | Code | 20 | Dinamik istek sayfası adı | 5 |
| `Used for Record Change` | Boolean |  | Kayıt değişikliği için kullanılır | 6 |
| `Independent` | Boolean |  | Bağımsız | 7 |

## Workflow Response

İş akışı yanıtları

> Tablo numarası 1521. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Response$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Response]`.

**Birincil anahtar:** `Function Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Function Name` | Code | 128 | İşlev adı | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Response Option Group` | Code | 20 | Yanıt seçenek grubu | 4 |
| `Independent` | Boolean |  | Bağımsız | 5 |

## Workflow User Group

İş akışı kullanıcı grupları

> Tablo numarası 1540. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow User Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow User Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Workflow User Group Member

İş akışı kullanıcı grubunun üyeleri

> Tablo numarası 1541. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow User Group Member$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow User Group Member]`.

**Birincil anahtar:** `Workflow User Group Code`, `User Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Workflow User Group Code` | Code | 20 | İş akışı kullanıcı grubu kodu | 1 |
| `User Name` | Code | 50 | Kullanıcı adı | 2 |
| `Sequence No.` | Integer |  | Sıra numarası | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Workflow User Group Code` | [`Workflow User Group`](#workflow-user-group) | Code ile eşleşir |
| `User Name` | [`User Setup`](#user-setup) | User ID ile eşleşir |

## Notification Entry

Gönderilmeyi bekleyen bildirimler

> Tablo numarası 1511. SQL adı: Business Central'da `[ŞİRKET ADI$Notification Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Notification Entry]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Type` | Enum |  | Tür (0 Yeni kayıt, 1 Onay, 2 Gecikti) | 3 |
| `Recipient User ID` | Code | 50 | Alıcı kullanıcı | 4 |
| `Triggered By Record` | RecordId |  | Bildirimi başlatan kayıt | 5 |
| `Link Target Page` | Integer |  | Bağlantının açacağı sayfa | 6 |
| `Custom Link` | Text | 250 | Özel bağlantı | 7 |
| `Error Message` | Text | 2048 | Hata iletisi | 8 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 9 |
| `Created By` | Code | 50 | Oluşturan kullanıcı | 10 |
| `Sender User ID` | Code | 50 | Gönderen kullanıcı | 18 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Recipient User ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Sender User ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |

## Notification Setup

Bildirim ayarları

> Tablo numarası 1512. SQL adı: Business Central'da `[ŞİRKET ADI$Notification Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Notification Setup]`.

**Birincil anahtar:** `User ID`, `Notification Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Code | 50 | Kullanıcı | 1 |
| `Notification Type` | Enum |  | Bildirim türü (0 Yeni kayıt, 1 Onay, 2 Gecikti) | 2 |
| `Notification Method` | Enum |  | Bildirim yöntemi (0 E-posta, 1 Not) | 3 |
| `Schedule` | Enum |  | Zamanlama (0 Hemen, 1 Günlük, 2 Haftalık, 3 Aylık); FlowField, SQL'de yok, kaynağı Notification Schedule | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |

## Job Queue Entry

İş kuyruğundaki zamanlanmış işler

> Tablo numarası 472. SQL adı: Business Central'da `[ŞİRKET ADI$Job Queue Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Queue Entry]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `User ID` | Text | 65 | Kullanıcı | 2 |
| `XML` | Blob |  | İş parametreleri (XML) | 3 |
| `Last Ready State` | DateTime |  | Son hazır olma zamanı | 4 |
| `Expiration Date/Time` | DateTime |  | Bitiş zamanı sınırı | 5 |
| `Earliest Start Date/Time` | DateTime |  | En erken başlama zamanı | 6 |
| `Object Type to Run` | Option |  | Çalışacak nesne türü (0 boş, 1 boş, 2 boş, 3 Rapor, 4 boş, 5 Codeunit) | 7 |
| `Object ID to Run` | Integer |  | Çalışacak nesne numarası | 8 |
| `Object Caption to Run` | Text | 250 | Çalışacak nesne adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 9 |
| `Report Output Type` | Enum |  | Rapor çıktı türü (0 PDF, 1 Word, 2 Excel, 3 Yazdır, 4 None (Processing only)) | 10 |
| `Maximum No. of Attempts to Run` | Integer |  | En çok deneme sayısı | 11 |
| `No. of Attempts to Run` | Integer |  | Deneme sayısı | 12 |
| `Status` | Option |  | Durum (0 Hazır, 1 İşlemde, 2 Hata, 3 Beklemede, 4 Bitti, 5 On Hold with Inactivity Timeout, 6 Bekliyor) | 13 |
| `Record ID to Process` | RecordId |  | İşlenecek kaydın RecordID değeri | 15 |
| `Parameter String` | Text | 250 | Parametre metni | 16 |
| `Recurring Job` | Boolean |  | Yinelenen iş | 17 |
| `No. of Minutes between Runs` | Integer |  | Çalışmalar arası dakika | 18 |
| `Run on Mondays` | Boolean |  | Pazartesi çalışır | 19 |
| `Run on Tuesdays` | Boolean |  | Salı çalışır | 20 |
| `Run on Wednesdays` | Boolean |  | Çarşamba çalışır | 21 |
| `Run on Thursdays` | Boolean |  | Perşembe çalışır | 22 |
| `Run on Fridays` | Boolean |  | Cuma çalışır | 23 |
| `Run on Saturdays` | Boolean |  | Cumartesi çalışır | 24 |
| `Run on Sundays` | Boolean |  | Pazar çalışır | 25 |
| `Starting Time` | Time |  | Başlangıç saati | 26 |
| `Ending Time` | Time |  | Bitiş saati | 27 |
| `Reference Starting Time` | DateTime |  | Referans başlangıç saati | 28 |
| `Next Run Date Formula` | DateFormula |  | Sonraki çalışma tarihi formülü | 29 |
| `Description` | Text | 250 | Açıklama | 30 |
| `Run in User Session` | Boolean |  | Kullanıcı oturumunda çalıştır | 31 |
| `User Session ID` | Integer |  | Kullanıcı oturumu numarası | 32 |
| `Job Queue Category Code` | Code | 10 | İş kuyruğu kategorisi kodu | 33 |
| `Error Message` | Text | 2048 | Hata iletisi | 34 |
| `User Service Instance ID` | Integer |  | Sunucu örneği numarası | 40 |
| `User Session Started` | DateTime |  | Oturumun başlama zamanı | 41 |
| `Notify On Success` | Boolean |  | Başarıda bildir | 43 |
| `User Language ID` | Integer |  | Kullanıcı dil numarası | 44 |
| `Printer Name` | Text | 250 | Yazıcı adı | 45 |
| `Report Request Page Options` | Boolean |  | Rapor istek sayfası seçenekleri | 46 |
| `Rerun Delay (sec.)` | Integer |  | Yeniden çalıştırma gecikmesi (saniye) | 47 |
| `System Task ID` | Guid |  | Sistem görevi numarası | 48 |
| `Scheduled` | Boolean |  | Zamanlandı; FlowField, SQL'de yok, kaynağı Scheduled Task | 49 |
| `Manual Recurrence` | Boolean |  | Elle yineleme | 50 |
| `Inactivity Timeout Period` | Integer |  | Hareketsizlik süresi | 52 |
| `Error Message Register Id` | Guid |  | Hata iletisi defteri numarası | 53 |
| `Job Timeout` | Duration |  | İş zaman aşımı | 54 |
| `Entry No.` | BigInteger |  | Kayıt numarası | 56 |
| `Priority Within Category` | Enum |  | Kategori içindeki öncelik | 57 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job Queue Category Code` | [`Job Queue Category`](#job-queue-category) | Code ile eşleşir |
| `Error Message Register Id` | [`Error Message Register`](#error-message-register) | ID ile eşleşir |

## Job Queue Log Entry

İş kuyruğu çalışma günlüğü

> Tablo numarası 474. SQL adı: Business Central'da `[ŞİRKET ADI$Job Queue Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Queue Log Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `ID` | Guid |  | Kimlik numarası | 2 |
| `User ID` | Text | 65 | Kullanıcı | 3 |
| `Start Date/Time` | DateTime |  | Başlangıç zamanı | 4 |
| `End Date/Time` | DateTime |  | Bitiş zamanı | 5 |
| `Object Type to Run` | Option |  | Çalışacak nesne türü (0 boş, 1 boş, 2 boş, 3 Rapor, 4 boş, 5 Codeunit) | 6 |
| `Object ID to Run` | Integer |  | Çalışacak nesne numarası | 7 |
| `Object Caption to Run` | Text | 250 | Çalışacak nesne adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 8 |
| `Status` | Option |  | Durum (0 Başarılı, 1 İşlemde, 2 Hata) | 9 |
| `Description` | Text | 250 | Açıklama | 10 |
| `Error Message` | Text | 2048 | Hata iletisi | 11 |
| `Job Queue Category Code` | Code | 10 | İş kuyruğu kategorisi kodu | 17 |
| `Error Call Stack` | Blob |  | Hata çağrı yığını | 18 |
| `Parameter String` | Text | 250 | Parametre metni | 19 |
| `Error Message Register Id` | Guid |  | Hata iletisi defteri numarası | 20 |
| `XML` | Blob |  | İş parametreleri (XML) | 21 |
| `System Task Id` | Guid |  | Sistem görevi numarası | 22 |
| `User Session ID` | Integer |  | Kullanıcı oturumu numarası | 32 |
| `User Service Instance ID` | Integer |  | Sunucu örneği numarası | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job Queue Category Code` | [`Job Queue Category`](#job-queue-category) | Code ile eşleşir |
| `Error Message Register Id` | [`Error Message Register`](#error-message-register) | ID ile eşleşir |

## Job Queue Category

İş kuyruğu kategorileri

> Tablo numarası 471. SQL adı: Business Central'da `[ŞİRKET ADI$Job Queue Category$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Queue Category]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 30 | Açıklama | 2 |
| `Recovery Task Id` | Guid |  | Kurtarma görevi numarası | 3 |
| `Recovery Task Start Time` | DateTime |  | Kurtarma görevi başlangıcı | 4 |

## Change Log Setup

Değişiklik günlüğü ayarı (tek satır)

> Tablo numarası 402. SQL adı: Business Central'da `[ŞİRKET ADI$Change Log Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Change Log Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Change Log Activated` | Boolean |  | Değişiklik günlüğü açık | 2 |

## Change Log Setup (Table)

Değişikliği izlenecek tablolar

> Tablo numarası 403. SQL adı: Business Central'da `[ŞİRKET ADI$Change Log Setup (Table)$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Change Log Setup (Table)]`.

**Birincil anahtar:** `Table No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table No.` | Integer |  | Tablo numarası | 1 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 2 |
| `Log Insertion` | Option |  | Eklemeleri kaydet (0 boş, 1 Bazı alanlar, 2 Bütün alanlar) | 3 |
| `Log Modification` | Option |  | Değişiklikleri kaydet (0 boş, 1 Bazı alanlar, 2 Bütün alanlar) | 4 |
| `Log Deletion` | Option |  | Silmeleri kaydet (0 boş, 1 Bazı alanlar, 2 Bütün alanlar) | 5 |
| `Monitor Sensitive Field` | Boolean |  | Hassas alanı izle | 6 |

## Change Log Setup (Field)

Değişikliği izlenecek alanlar

> Tablo numarası 404. SQL adı: Business Central'da `[ŞİRKET ADI$Change Log Setup (Field)$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Change Log Setup (Field)]`.

**Birincil anahtar:** `Table No.`, `Field No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table No.` | Integer |  | Tablo numarası | 1 |
| `Field No.` | Integer |  | Alan numarası | 2 |
| `Field Caption` | Text | 100 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 3 |
| `Log Insertion` | Boolean |  | Eklemeleri kaydet | 4 |
| `Log Modification` | Boolean |  | Değişiklikleri kaydet | 5 |
| `Log Deletion` | Boolean |  | Silmeleri kaydet | 6 |
| `Monitor Sensitive Field` | Boolean |  | Hassas alanı izle | 7 |
| `Notify` | Boolean |  | Bildir | 8 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Table No.` | [`Change Log Setup (Table)`](#change-log-setup-table) | Table No. ile eşleşir |

## Change Log Entry

Değişiklik günlüğü: kim, ne zaman, neyi değiştirdi

> Tablo numarası 405. SQL adı: Business Central'da `[ŞİRKET ADI$Change Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Change Log Entry]`.

> Yalnızca değişiklik günlüğü açıksa ve tablo `Change Log Setup (Table)` içinde tanımlıysa dolar.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | BigInteger |  | Kayıt numarası | 1 |
| `Date and Time` | DateTime |  | Tarih ve saat | 2 |
| `Time` | Time |  | Saat | 3 |
| `User ID` | Code | 50 | Kullanıcı | 4 |
| `Table No.` | Integer |  | Tablo numarası | 5 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 6 |
| `Field No.` | Integer |  | Alan numarası | 7 |
| `Field Caption` | Text | 80 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 8 |
| `Type of Change` | Enum |  | Değişiklik türü (0 Ekleme, 1 Değiştirme, 2 Silme) | 9 |
| `Old Value` | Text | 2048 | Eski değer | 10 |
| `New Value` | Text | 2048 | Yeni değer | 11 |
| `Primary Key` | Text | 250 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 12 |
| `Primary Key Field 1 No.` | Integer |  | Anahtar 1. alan numarası | 13 |
| `Primary Key Field 1 Caption` | Text | 80 | Anahtar 1. alan adı; FlowField, SQL'de yok, kaynağı Field | 14 |
| `Primary Key Field 1 Value` | Text | 50 | Anahtar 1. alan değeri | 15 |
| `Primary Key Field 2 No.` | Integer |  | Anahtar 2. alan numarası | 16 |
| `Primary Key Field 2 Caption` | Text | 80 | Anahtar 2. alan adı; FlowField, SQL'de yok, kaynağı Field | 17 |
| `Primary Key Field 2 Value` | Text | 50 | Anahtar 2. alan değeri | 18 |
| `Primary Key Field 3 No.` | Integer |  | Anahtar 3. alan numarası | 19 |
| `Primary Key Field 3 Caption` | Text | 80 | Anahtar 3. alan adı; FlowField, SQL'de yok, kaynağı Field | 20 |
| `Primary Key Field 3 Value` | Text | 50 | Anahtar 3. alan değeri | 21 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 22 |
| `Protected` | Boolean |  | Korumalı | 25 |
| `Changed Record SystemId` | Guid |  | Değişen kaydın SystemId değeri | 26 |
| `Notification Status` | Enum |  | Bildirim durumu | 27 |
| `Field Log Entry Feature` | Enum |  | Günlük kaydının kaynağı | 28 |
| `Notification Message Id` | Guid |  | Bildirim iletisi numarası | 29 |

## Activity Log

Arka plan işlemlerinin günlüğü

> Tablo numarası 710. SQL adı: Business Central'da `[ŞİRKET ADI$Activity Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Activity Log]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 2 |
| `Activity Date` | DateTime |  | İşlem zamanı | 3 |
| `User ID` | Code | 50 | Kullanıcı | 4 |
| `Status` | Option |  | Durum (0 Başarılı, 1 Başarısız) | 5 |
| `Context` | Text | 30 | Bağlam | 6 |
| `Description` | Text | 250 | Açıklama | 10 |
| `Activity Message` | Text | 250 | İşlem iletisi | 20 |
| `Detailed Info` | Blob |  | Ayrıntılı bilgi | 21 |
| `Table No Filter` | Integer |  | Tablo numarası süzgeci | 22 |

## Error Message

Hata iletileri

> Tablo numarası 700. SQL adı: Business Central'da `[ŞİRKET ADI$Error Message$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Error Message]`.

> Tablodaki 20 alandan öne çıkan 19 alan listelenir.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 2 |
| `Field Number` | Integer |  | Alan numarası | 3 |
| `Message Type` | Option |  | İleti türü (0 Hata, 1 Uyarı, 2 Bilgi) | 4 |
| `Additional Information` | Text | 250 | Ek bilgi | 6 |
| `Support Url` | Text | 250 | Destek bağlantısı | 7 |
| `Table Number` | Integer |  | Tablo numarası | 8 |
| `Context Record ID` | RecordId |  | Bağlamdaki kaydın RecordID değeri | 10 |
| `Field Name` | Text | 80 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 11 |
| `Table Name` | Text | 80 | Tablo adı; FlowField, SQL'de yok, kaynağı Table Metadata | 12 |
| `Context Field Number` | Integer |  | Bağlam alan numarası | 13 |
| `Context Table Number` | Integer |  | Bağlam tablo numarası | 14 |
| `Context Field Name` | Text | 80 | Bağlam alan adı; FlowField, SQL'de yok, kaynağı Field | 15 |
| `Register ID` | Guid |  | Hata defteri numarası | 16 |
| `Created On` | DateTime |  | Oluşturma zamanı | 17 |
| `Context` | Boolean |  | Bağlam kaydı mı | 18 |
| `Duplicate` | Boolean |  | Yinelenen | 20 |
| `Error Call Stack` | Blob |  | Hata çağrı yığını | 21 |
| `Message` | Text | 2048 | İleti | 22 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Register ID` | [`Error Message Register`](#error-message-register) | ID ile eşleşir |

## Error Message Register

Hata iletisi defteri

> Tablo numarası 701. SQL adı: Business Central'da `[ŞİRKET ADI$Error Message Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Error Message Register]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `Created On` | DateTime |  | Oluşturma zamanı | 2 |
| `User ID` | Code | 50 | Kullanıcı | 3 |
| `Errors` | Integer |  | Hata sayısı; FlowField, SQL'de yok, kaynağı Error Message | 5 |
| `Warnings` | Integer |  | Uyarı sayısı; FlowField, SQL'de yok, kaynağı Error Message | 6 |
| `Information` | Integer |  | Bilgi iletisi sayısı; FlowField, SQL'de yok, kaynağı Error Message | 7 |
| `Message` | Text | 2048 | İleti | 8 |

## Incoming Document

Gelen belgeler (satıcı faturası taramaları vb.)

> Tablo numarası 130. SQL adı: Business Central'da `[ŞİRKET ADI$Incoming Document$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Incoming Document]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 3 |
| `Created By User ID` | Guid |  | Oluşturan kullanıcı | 4 |
| `Created By User Name` | Code | 50 | Oluşturan kullanıcının adı; FlowField, SQL'de yok, kaynağı User | 5 |
| `Released` | Boolean |  | Serbest bırakıldı | 6 |
| `Released Date-Time` | DateTime |  | Serbest bırakma zamanı | 7 |
| `Released By User ID` | Guid |  | Serbest bırakan kullanıcı | 8 |
| `Released By User Name` | Code | 50 | Serbest bırakan kullanıcının adı; FlowField, SQL'de yok, kaynağı User | 9 |
| `Last Date-Time Modified` | DateTime |  | Son değişiklik zamanı | 10 |
| `Last Modified By User ID` | Guid |  | Son değiştiren kullanıcı | 11 |
| `Last Modified By User Name` | Code | 50 | Son değiştiren kullanıcının adı; FlowField, SQL'de yok, kaynağı User | 12 |
| `Posted` | Boolean |  | Kaydedildi | 13 |
| `Posted Date-Time` | DateTime |  | Kaydedilme zamanı | 14 |
| `Document Type` | Enum |  | Belge türü (0 Günlük, 1 Satış faturası, 2 Satış alacak dekontu, 3 Satınalma faturası, 4 Satınalma alacak dekontu, 5 boş, 6 Servis faturası, 7 Servis alacak dekontu) | 15 |
| `Document No.` | Code | 20 | Belge numarası | 16 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 17 |
| `Status` | Enum |  | Durum (0 Yeni, 1 Serbest bırakıldı, 2 Reddedildi, 3 Kaydedildi, 4 Oluşturuldu, 5 Başarısız, 6 Onay bekliyor) | 18 |
| `URL` | Text | 1024 | Web adresi | 60 |
| `Vendor Name` | Text | 100 | Satıcı adı | 23 |
| `Vendor VAT Registration No.` | Text | 30 | Satıcının vergi numarası | 24 |
| `Vendor IBAN` | Code | 50 | Satıcının IBAN'ı | 25 |
| `Document Date` | Date |  | Belge tarihi | 26 |
| `Vendor Bank Branch No.` | Text | 20 | Satıcının banka şube kodu | 27 |
| `Vendor Bank Account No.` | Text | 30 | Satıcının banka hesap numarası | 28 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 29 |
| `Data Exchange Type` | Code | 20 | Veri alışverişi türü | 30 |
| `OCR Data Corrected` | Boolean |  | OCR verisi düzeltildi | 31 |
| `OCR Status` | Option |  | OCR durumu (0 boş, 1 Hazır, 2 Gönderildi, 3 Hata, 4 Başarılı, 5 Doğrulama bekliyor) | 32 |
| `OCR Track ID` | Text | 20 | OCR izleme numarası | 33 |
| `OCR Service Doc. Template Code` | Code | 20 | OCR belge şablonu kodu | 38 |
| `OCR Service Doc. Template Name` | Text | 50 | OCR belge şablonu adı; FlowField, SQL'de yok, kaynağı OCR Service Document Template | 39 |
| `OCR Process Finished` | Boolean |  | OCR işlemi bitti | 40 |
| `Created Doc. Error Msg. Type` | Option |  | Belge oluşturma hatası türü (0 boş, 1 Hata, 2 Uyarı) | 41 |
| `Vendor Id` | Guid |  | Satıcı kaydının SystemId değeri | 42 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 50 |
| `Amount Excl. VAT` | Decimal |  | KDV hariç tutar | 51 |
| `Amount Incl. VAT` | Decimal |  | KDV dahil tutar | 52 |
| `VAT Amount` | Decimal |  | KDV tutarı | 53 |
| `Due Date` | Date |  | Vade tarihi | 54 |
| `Vendor Invoice No.` | Code | 35 | Satıcının fatura numarası | 55 |
| `Order No.` | Code | 20 | Sipariş numarası | 56 |
| `Vendor Phone No.` | Text | 30 | Satıcının telefonu | 57 |
| `Related Record ID` | RecordId |  | İlgili kaydın RecordID değeri | 58 |
| `Job Queue Status` | Enum |  | İş kuyruğu durumu (0 boş, 1 Zamanlandı, 2 Hata, 3 İşleniyor) | 160 |
| `Job Queue Entry ID` | Guid |  | İş kuyruğu kaydı | 161 |
| `Processed` | Boolean |  | İşlendi | 162 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Vendor Id` | [`Vendor`](03-satici.md#vendor) | SystemId ile eşleşir |

## Incoming Document Attachment

Gelen belgelerin dosyaları

> Tablo numarası 133. SQL adı: Business Central'da `[ŞİRKET ADI$Incoming Document Attachment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Incoming Document Attachment]`.

**Birincil anahtar:** `Incoming Document Entry No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Incoming Document Entry No.` | Integer |  | Gelen belge kayıt numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 3 |
| `Created By User Name` | Code | 50 | Oluşturan kullanıcının adı | 4 |
| `Name` | Text | 250 | Ad | 5 |
| `Type` | Option |  | Tür (0 boş, 1 Resim, 2 PDF, 3 Word, 4 Excel, 5 PowerPoint, 6 E-posta, 7 XML, 8 Diğer) | 6 |
| `File Extension` | Text | 30 | Dosya uzantısı | 7 |
| `Content` | Blob |  | İçerik | 8 |
| `Document No.` | Code | 20 | Belge numarası | 9 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 10 |
| `Document Table No. Filter` | Integer |  | Belge tablosu numarası süzgeci; FlowFilter, SQL'de yok | 11 |
| `Document Type Filter` | Enum |  | Belge türü süzgeci (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi); FlowFilter, SQL'de yok | 12 |
| `Document No. Filter` | Code | 20 | Belge numarası süzgeci; FlowFilter, SQL'de yok | 13 |
| `Journal Template Name Filter` | Code | 20 | Günlük şablonu adı süzgeci; FlowFilter, SQL'de yok | 14 |
| `Journal Batch Name Filter` | Code | 20 | Günlük grubu adı süzgeci; FlowFilter, SQL'de yok | 15 |
| `Journal Line No. Filter` | Integer |  | Günlük satırı numarası süzgeci; FlowFilter, SQL'de yok | 16 |
| `Default` | Boolean |  | Varsayılan | 17 |
| `Use for OCR` | Boolean |  | OCR için kullan | 18 |
| `External Document Reference` | Text | 50 | Dış belge bağlantısı | 19 |
| `OCR Service Document Reference` | Text | 50 | OCR hizmeti belge referansı | 20 |
| `Generated from OCR` | Boolean |  | OCR ile üretildi | 21 |
| `Main Attachment` | Boolean |  | Ana ek | 22 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Incoming Document Entry No.` | [`Incoming Document`](#incoming-document) | Entry No. ile eşleşir |

## Document Attachment

Kart ve belgelere eklenen dosyalar

> Tablo numarası 1173. SQL adı: Business Central'da `[ŞİRKET ADI$Document Attachment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Document Attachment]`.

> Base Application uygulamasının eklediği alanlar: `E-Document Attachment`, `E-Document Entry No.`. SQL'de sütun adının sonuna `$437dbf0e-84ff-417a-965d-ed2bb9650972` eklenir.

**Birincil anahtar:** `Table ID`, `No.`, `Document Type`, `Line No.`, `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Attached Date` | DateTime |  | Eklenme zamanı | 4 |
| `File Name` | Text | 250 | Dosya adı | 5 |
| `File Type` | Enum |  | Dosya türü (0 boş, 1 Resim, 2 PDF, 3 Word, 4 Excel, 5 PowerPoint, 6 E-posta, 7 XML, 8 Diğer) | 6 |
| `File Extension` | Text | 30 | Dosya uzantısı | 7 |
| `Document Reference ID` | Media |  | Belge içeriği (medya) | 8 |
| `Attached By` | Guid |  | Ekleyen kullanıcı | 9 |
| `User` | Code | 50 | Kullanıcı; FlowField, SQL'de yok, kaynağı User | 10 |
| `Document Flow Purchase` | Boolean |  | Satınalma belgelerine taşınsın | 11 |
| `Document Flow Sales` | Boolean |  | Satış belgelerine taşınsın | 12 |
| `Document Type` | Enum |  | Belge türü | 13 |
| `Line No.` | Integer |  | Satır numarası | 14 |
| `VAT Report Config. Code` | Enum |  | KDV raporu yapılandırma kodu (0 AB satış listesi, 1 KDV beyannamesi, 2 Intrastat raporu) | 15 |
| `Document Flow Service` | Boolean |  | Servis belgelerine taşınsın | 20 |
| `Document Flow Production` | Boolean |  | Üretim belgelerine taşınsın | 21 |
| `E-Document Attachment` | Boolean |  | E-belge eki | 6360 |
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası | 6361 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Entry No.` | [`E-Document`](22-e-belge.md#e-document) | Entry No ile eşleşir |

## Email Message

E-posta iletileri

> Tablo numarası 8900. SQL adı: `[ŞİRKET ADI$Email Message$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Guid |  | Kayıt kimliği (GUID) | 1 |
| `Subject` | Text | 2048 | Konu | 2 |
| `Body` | Blob |  | Gövde | 3 |
| `Editable` | Boolean |  | Düzenlenebilir | 4 |
| `HTML Formatted Body` | Boolean |  | Gövde HTML biçiminde | 5 |
| `No. of Modifies` | Integer |  | Değişiklik sayısı | 6 |
| `External Id` | Text | 2048 | Dış ileti kimliği | 7 |
| `Message Headers` | Blob |  | İleti üst bilgileri | 8 |

## Email Outbox

Gönderilmeyi bekleyen e-postalar

> Tablo numarası 8888. SQL adı: `[ŞİRKET ADI$Email Outbox$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Kayıt numarası | 1 |
| `Message Id` | Guid |  | Mesaj numarası | 2 |
| `Account Id` | Guid |  | Hesap kaydının SystemId değeri | 3 |
| `Connector` | Enum |  | Bağlayıcı | 4 |
| `User Security Id` | Guid |  | Kullanıcının güvenlik numarası (GUID) | 5 |
| `Description` | Text | 2048 | Açıklama | 6 |
| `Status` | Enum |  | Durum (0 boş, 1 Taslak, 2 Bekliyor, 3 İşleniyor, 4 Başarısız) | 8 |
| `Task Scheduler Id` | Guid |  | Zamanlanmış görev numarası | 9 |
| `Sender` | Code | 50 | Gönderen; FlowField, SQL'de yok, kaynağı User | 10 |
| `Date Queued` | DateTime |  | Kuyruğa giriş zamanı | 11 |
| `Date Failed` | DateTime |  | Başarısız olma zamanı | 12 |
| `Send From` | Text | 250 | Gönderen adres | 13 |
| `Error Message` | Text | 2048 | Hata iletisi | 14 |
| `Date Sending` | DateTime |  | Gönderme zamanı | 15 |
| `External Id` | Text | 2048 | Dış ileti kimliği | 16 |
| `Retry No.` | Integer |  | Yeniden deneme numarası | 17 |
| `Is Background Task` | Boolean |  | Arka plan görevi | 18 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Message Id` | [`Email Message`](#email-message) | Id ile eşleşir |

## Sent Email

Gönderilen e-postalar

> Tablo numarası 8889. SQL adı: `[ŞİRKET ADI$Sent Email$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Kayıt numarası | 1 |
| `Message Id` | Guid |  | Mesaj numarası | 2 |
| `Account Id` | Guid |  | Hesap kaydının SystemId değeri | 3 |
| `Connector` | Enum |  | Bağlayıcı | 4 |
| `User Security Id` | Guid |  | Kullanıcının güvenlik numarası (GUID) | 5 |
| `Description` | Text | 2048 | Açıklama | 6 |
| `Date Time Sent` | DateTime |  | Gönderilme zamanı | 7 |
| `Sender` | Code | 50 | Gönderen; FlowField, SQL'de yok, kaynağı User | 10 |
| `Sent From` | Text | 250 | Gönderen adres | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Message Id` | [`Email Message`](#email-message) | Id ile eşleşir |

## Email Scenario

E-posta senaryosuna göre gönderen hesap

> Tablo numarası 8906. SQL adı: `[ŞİRKET ADI$Email Scenario$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Scenario`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Scenario` | Enum |  | Senaryo | 1 |
| `Connector` | Enum |  | Bağlayıcı | 2 |
| `Account Id` | Guid |  | Hesap kaydının SystemId değeri | 3 |

## Email Recipient

E-posta alıcıları

> Tablo numarası 8903. SQL adı: `[ŞİRKET ADI$Email Recipient$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Email Message Id`, `Email Address`, `Email Recipient Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Email Message Id` | Guid |  | E-posta iletisi numarası | 1 |
| `Email Address` | Text | 250 | E-posta adresi | 2 |
| `Email Recipient Type` | Enum |  | Alıcı türü (0 Kime, 1 Bilgi, 3 Gizli) | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Email Message Id` | [`Email Message`](#email-message) | Id ile eşleşir |

## Config. Package

Yapılandırma paketleri (RapidStart, veri aktarma)

> Tablo numarası 8623. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Package$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Package]`.

> Tablodaki 14 alandan öne çıkan 13 alan listelenir.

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
| `Import Error` | Text | 2048 | İçe aktarma hatası | 20 |
| `Apply Error` | Text | 2048 | Uygulama hatası | 21 |

## Config. Package Table

Yapılandırma paketinin tabloları

> Tablo numarası 8613. SQL adı: Business Central'da `[ŞİRKET ADI$Config_ Package Table$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Config_ Package Table]`.

> Tablodaki 30 alandan öne çıkan 28 alan listelenir.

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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Config. Package`](#config-package) | Code ile eşleşir |
| `Data Template` | [`Config. Template Header`](#config-template-header) | Code ile eşleşir |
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
| `Type` | Enum |  | Tür | 3 |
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

## Data Exch. Def

Veri alışverişi tanımları (banka dosyası, e-belge)

> Tablo numarası 1222. SQL adı: Business Central'da `[ŞİRKET ADI$Data Exch_ Def$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Exch_ Def]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Type` | Enum |  | Tür (0 Banka ekstresi alma, 1 Ödeme dosyası verme, 2 Bordro alma, 3 Genel içe aktarma, 4 Positive Pay Export, 5 Genel dışa aktarma) | 3 |
| `Reading/Writing XMLport` | Integer |  | Okuma/yazma XMLport numarası | 4 |
| `Header Lines` | Integer |  | Başlık satırı sayısı | 5 |
| `Header Tag` | Text | 250 | Başlık etiketi | 8 |
| `Footer Tag` | Text | 250 | Alt bilgi etiketi | 9 |
| `Column Separator` | Option |  | Sütun ayırıcısı (0 boş, 1 Sekme, 2 Noktalı virgül, 3 Virgül, 4 Boşluk, 5 Özel) | 10 |
| `File Encoding` | Option |  | Dosya kodlaması | 11 |
| `File Type` | Option |  | Dosya türü | 13 |
| `Ext. Data Handling Codeunit` | Integer |  | Dış veri codeunit numarası | 14 |
| `Reading/Writing Codeunit` | Integer |  | Okuma/yazma codeunit numarası | 15 |
| `Validation Codeunit` | Integer |  | Doğrulama codeunit numarası | 16 |
| `Data Handling Codeunit` | Integer |  | Veri işleme codeunit numarası | 17 |
| `User Feedback Codeunit` | Integer |  | Geri bildirim codeunit numarası | 18 |
| `Custom Column Separator` | Text | 10 | Özel sütun ayırıcısı | 19 |
| `Line Separator` | Option |  | Satır ayırıcısı | 20 |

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
| `Incoming Entry No.` | [`Incoming Document`](#incoming-document) | Entry No. ile eşleşir |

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
| `Column No.` | [`Data Exch. Column Def`](#data-exch-column-def) | Column No. ile eşleşir; Data Exch. Def Code = Data Exch. Def Code; Data Exch. Line Def Code = Data Exch. Line Def Code |

## Integration Table Mapping

Dataverse/CRM tablo eşlemeleri

> Tablo numarası 5335. SQL adı: Business Central'da `[ŞİRKET ADI$Integration Table Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Integration Table Mapping]`.

> Tablodaki 41 alandan öne çıkan 26 alan listelenir.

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
| `Direction` | Option |  | Yön (0 Çift yönlü, 1 Karşı tabloya, 2 Karşı tablodan) | 10 |
| `Synch. Int. Tbl. Mod. On Fltr.` | DateTime |  | Karşı tarafta değişiklik zamanı süzgeci | 12 |
| `Synch. Modified On Filter` | DateTime |  | Son eşitlenen değişiklik zamanı süzgeci | 13 |
| `Table Filter` | Blob |  | Tablo adı süzgeci | 14 |
| `Integration Table Filter` | Blob |  | Karşı tablo adı süzgeci | 15 |
| `Synch. Only Coupled Records` | Boolean |  | Yalnızca eşlenmiş kayıtları eşitle | 16 |
| `Parent Name` | Code | 20 | Üst eşleme adı | 17 |
| `Delete After Synchronization` | Boolean |  | Eşitlemeden sonra sil | 22 |
| `Deletion-Conflict Resolution` | Enum |  | Silme çakışmasının çözümü (0 Yok, 1 Kaydı geri getir, 2 Eşlemeyi sil) | 25 |
| `Update-Conflict Resolution` | Enum |  | Güncelleme çakışmasının çözümü | 26 |
| `Uncouple Codeunit ID` | Integer |  | Eşlemeyi kaldıran codeunit numarası | 27 |
| `Coupling Codeunit ID` | Integer |  | Eşlemeyi yapan codeunit numarası | 28 |
| `Synch. After Bulk Coupling` | Boolean |  | Toplu eşlemeden sonra eşitle | 29 |
| `Dependency Filter` | Text | 250 | Bağlı eşlemeler süzgeci | 30 |
| `Create New in Case of No Match` | Boolean |  | Eşleşme yoksa yeni oluştur | 31 |
| `Type` | Enum |  | Tür | 32 |
| `Table Caption` | Text | 250 | Tablo adı | 35 |
| `No. of Errors` | Integer |  | Hata sayısı; FlowField, SQL'de yok, kaynağı Integration Synch. Job | 98 |
| `User Defined` | Boolean |  | Kullanıcı tanımlı | 103 |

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
| `Transformation Direction` | Enum |  | Dönüştürme yönü | 14 |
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

## User Task

Kullanıcı görevleri

> Tablo numarası 1170. SQL adı: Business Central'da `[ŞİRKET ADI$User Task$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$User Task]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Title` | Text | 250 | Unvan | 2 |
| `Created By` | Guid |  | Oluşturan kullanıcı | 3 |
| `Created DateTime` | DateTime |  | Oluşturma zamanı | 4 |
| `Assigned To` | Guid |  | Atanan kullanıcı | 5 |
| `Completed By` | Guid |  | Tamamlayan | 7 |
| `Completed DateTime` | DateTime |  | Tamamlanma zamanı | 8 |
| `Due DateTime` | DateTime |  | Vade zamanı | 9 |
| `Percent Complete` | Integer |  | Tamamlanma yüzdesi | 10 |
| `Start DateTime` | DateTime |  | Başlangıç zamanı | 11 |
| `Priority` | Option |  | Öncelik (0 boş, 1 Düşük, 2 Normal, 3 Yüksek) | 12 |
| `Description` | Blob |  | Açıklama | 13 |
| `Created By User Name` | Code | 50 | Oluşturan kullanıcının adı; FlowField, SQL'de yok, kaynağı User | 14 |
| `Assigned To User Name` | Code | 50 | Atanan kullanıcının adı; FlowField, SQL'de yok, kaynağı User | 15 |
| `Completed By User Name` | Code | 50 | Tamamlayan kullanıcının adı; FlowField, SQL'de yok, kaynağı User | 16 |
| `Object Type` | Option |  | Açılacak nesne türü (0 boş, 1 boş, 2 boş, 3 Rapor, 4 boş, 5 boş, 6 boş, 7 boş, 8 Sayfa) | 17 |
| `Object ID` | Integer |  | Açılacak nesne numarası | 18 |
| `Parent ID` | Integer |  | Üst görev numarası | 19 |
| `User Task Group Assigned To` | Code | 20 | Atanan görev grubu | 20 |
| `ShouldShowPendingTasks` | Boolean |  | Bekleyen görevleri göster; FlowFilter, SQL'de yok | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User Task Group Assigned To` | [`User Task Group`](#user-task-group) | Code ile eşleşir |

## User Task Group

Görev atanan kullanıcı grupları

> Tablo numarası 1175. SQL adı: Business Central'da `[ŞİRKET ADI$User Task Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$User Task Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## AAD Application

API'ye erişen Microsoft Entra uygulamaları

> Tablo numarası 9012. SQL adı: Business Central'da `[AAD Application$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[AAD Application]`.

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Client Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Client Id` | Guid |  | Uygulama (istemci) kimliği | 1 |
| `State` | Option |  | Durum (0 Açık, 1 Kapalı) | 2 |
| `App ID` | Guid |  | Uzantı kimliği | 5 |
| `App Name` | Text | 250 | Uzantı adı | 6 |
| `Description` | Text | 50 | Açıklama | 10 |
| `Contact Information` | Text | 50 | İletişim bilgisi | 11 |
| `Permission Granted` | Boolean |  | İzin verildi | 12 |
| `User ID` | Guid |  | Kullanıcı | 20 |

## Retention Period

Veri saklama süreleri

> Tablo numarası 3900. SQL adı: `[ŞİRKET ADI$Retention Period$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Retention Period` | Enum |  | Saklama süresi (0 Hiç silme, 1 Özel, 2 1 hafta, 3 1 ay, 4 3 ay, 5 6 ay, 6 1 yıl, 7 5 yıl, 8 28 gün, 9 3 yıl) | 3 |
| `Ret. Period Calculation` | DateFormula |  | Saklama süresi hesaplama formülü | 4 |

## Retention Policy Setup

Tablolara göre veri saklama kuralları

> Tablo numarası 3901. SQL adı: `[ŞİRKET ADI$Retention Policy Setup$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Table Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Id` | Integer |  | Tablo numarası | 1 |
| `Table Name` | Text | 30 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 2 |
| `Table Caption` | Text | 249 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 3 |
| `Retention Period` | Code | 20 | Saklama süresi | 4 |
| `Enabled` | Boolean |  | Etkin | 5 |
| `Apply to all records` | Boolean |  | Bütün kayıtlara uygula | 6 |
| `Date Field No.` | Integer |  | Tarih alanı numarası | 7 |
| `Date Field Name` | Text | 30 | Tarih alanı adı; FlowField, SQL'de yok, kaynağı Field | 8 |
| `Date Field Caption` | Text | 80 | Tarih alanı başlığı; FlowField, SQL'de yok, kaynağı Field | 9 |
| `Manual` | Boolean |  | Elle | 10 |
| `Number Of Records Deleted` | Integer |  | Silinen kayıt sayısı | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Retention Period` | [`Retention Period`](#retention-period) | Code ile eşleşir |

## Retention Policy Setup Line

Veri saklama kuralının ayrıntı satırları

> Tablo numarası 3902. SQL adı: `[ŞİRKET ADI$Retention Policy Setup Line$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Base Application uygulamasının eklediği alanlar: `Keep Last Version`. SQL'de sütun adının sonuna `$437dbf0e-84ff-417a-965d-ed2bb9650972` eklenir.

**Birincil anahtar:** `Table ID`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Table Name` | Text | 30 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 2 |
| `Table Caption` | Text | 249 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Enabled` | Boolean |  | Etkin | 5 |
| `Retention Period` | Code | 20 | Saklama süresi | 6 |
| `Date Field No.` | Integer |  | Tarih alanı numarası | 7 |
| `Date Field Name` | Text | 30 | Tarih alanı adı; FlowField, SQL'de yok, kaynağı Field | 8 |
| `Date Field Caption` | Text | 80 | Tarih alanı başlığı; FlowField, SQL'de yok, kaynağı Field | 9 |
| `Table Filter` | Blob |  | Tablo adı süzgeci | 10 |
| `Table Filter Text` | Text | 2048 | Tablo süzgeci metni | 11 |
| `Locked` | Boolean |  | Kilitli | 12 |
| `Keep Last Version` | Boolean |  | Son sürümü koru | 3999 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Retention Period` | [`Retention Period`](#retention-period) | Code ile eşleşir |
