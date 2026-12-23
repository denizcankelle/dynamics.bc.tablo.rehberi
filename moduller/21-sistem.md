# Sistem ve Onay Modülü

[← Ana sayfa](../README.md) · 98 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`User Setup`](#user-setup) | Kullanıcı ayarları: kayıt tarihi aralığı, onay limitleri, temsilci kodu | 38 |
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
| [`Error Message`](#error-message) | Hata iletileri | 20 |
| [`Error Message Register`](#error-message-register) | Hata iletisi defteri | 7 |
| [`Incoming Document`](#incoming-document) | Gelen belgeler (satıcı faturası taramaları vb.) | 47 |
| [`Incoming Document Attachment`](#incoming-document-attachment) | Gelen belgelerin dosyaları | 23 |
| [`Document Attachment`](#document-attachment) | Kart ve belgelere eklenen dosyalar | 21 |
| [`Email Message`](#email-message) | E-posta iletileri | 8 |
| [`Email Outbox`](#email-outbox) | Gönderilmeyi bekleyen e-postalar | 17 |
| [`Sent Email`](#sent-email) | Gönderilen e-postalar | 9 |
| [`Email Scenario`](#email-scenario) | E-posta senaryosuna göre gönderen hesap | 3 |
| [`Email Recipient`](#email-recipient) | E-posta alıcıları | 3 |
| [`User Task`](#user-task) | Kullanıcı görevleri | 20 |
| [`User Task Group`](#user-task-group) | Görev atanan kullanıcı grupları | 2 |
| [`AAD Application`](#aad-application) | API'ye erişen Microsoft Entra uygulamaları | 8 |
| [`Retention Period`](#retention-period) | Veri saklama süreleri | 4 |
| [`Retention Policy Setup`](#retention-policy-setup) | Tablolara göre veri saklama kuralları | 11 |
| [`Retention Policy Setup Line`](#retention-policy-setup-line) | Veri saklama kuralının ayrıntı satırları | 13 |
| [`Workflow Step Argument`](#workflow-step-argument) | İş akışı adımının ayarları (onaylayan, vade, bildirim) | 27 |
| [`Workflow Step Argument Archive`](#workflow-step-argument-archive) | Tamamlanan iş akışı adımlarının ayarları | 26 |
| [`Workflow Step Instance Archive`](#workflow-step-instance-archive) | Tamamlanan iş akışlarının adımları | 19 |
| [`Workflow Rule`](#workflow-rule) | Alan değişikliğini izleyen iş akışı koşulları | 8 |
| [`Workflow Category`](#workflow-category) | İş akışı kategorileri | 2 |
| [`Workflow - Record Change`](#workflow---record-change) | Onay bekleyen alan değişiklikleri | 9 |
| [`Workflow Record Change Archive`](#workflow-record-change-archive) | Sonuçlanan alan değişiklikleri | 8 |
| [`Workflow - Table Relation`](#workflow---table-relation) | İş akışında tabloları birbirine bağlayan alanlar | 8 |
| [`Workflow Table Relation Value`](#workflow-table-relation-value) | Çalışan iş akışında bağlantı alanlarının değerleri | 9 |
| [`WF Event/Response Combination`](#wf-eventresponse-combination) | Hangi olaydan sonra hangi yanıtın gelebileceği | 4 |
| [`Workflow Event Queue`](#workflow-event-queue) | Sırada bekleyen iş akışı olayları | 7 |
| [`Workflow Webhook Entry`](#workflow-webhook-entry) | Power Automate gibi dış iş akışlarına gönderilen onaylar | 10 |
| [`Workflow Webhook Notification`](#workflow-webhook-notification) | Dış iş akışına gönderilen bildirimler | 7 |
| [`Workflow Webhook Subscription`](#workflow-webhook-subscription) | Dış iş akışlarının abonelikleri | 10 |
| [`Overdue Approval Entry`](#overdue-approval-entry) | Gecikmiş onaylar için gönderilen hatırlatmalar | 15 |
| [`Notification Schedule`](#notification-schedule) | Kullanıcıya bildirim gönderme zamanı | 15 |
| [`Sent Notification Entry`](#sent-notification-entry) | Gönderilmiş bildirimler | 12 |
| [`My Notifications`](#my-notifications) | Kullanıcının açtığı ve kapattığı bildirimler | 7 |
| [`Job Queue Notification Setup`](#job-queue-notification-setup) | İş kuyruğu hata bildirimi ayarı (tek satır) | 9 |
| [`Job Queue Notified Admin`](#job-queue-notified-admin) | İş kuyruğu hatası bildirilen yöneticiler | 1 |
| [`Incoming Document Approver`](#incoming-document-approver) | Gelen belgeleri onaylayabilen kullanıcılar | 1 |
| [`Incoming Documents Setup`](#incoming-documents-setup) | Gelen belge kurulumu (tek satır) | 5 |
| [`OCR Service Setup`](#ocr-service-setup) | OCR hizmeti kurulumu (tek satır) | 15 |
| [`OCR Service Document Template`](#ocr-service-document-template) | OCR belge şablonları | 2 |
| [`Doc. Exch. Service Setup`](#doc-exch-service-setup) | Belge alışverişi hizmeti kurulumu (tek satır) | 18 |
| [`Report Inbox`](#report-inbox) | Arka planda çalışan raporların çıktıları | 10 |
| [`Email Message Attachment`](#email-message-attachment) | E-posta ekleri | 8 |
| [`Email Related Record`](#email-related-record) | E-postanın ilgili olduğu kayıtlar | 5 |
| [`Email Error`](#email-error) | E-posta gönderim hataları | 6 |
| [`Email Retry`](#email-retry) | E-posta yeniden gönderme denemeleri | 15 |
| [`Email Inbox`](#email-inbox) | Alınan e-postalar | 14 |
| [`Email Rate Limit`](#email-rate-limit) | E-posta hesabının gönderim sınırları | 6 |
| [`Email View Policy`](#email-view-policy) | Kullanıcının hangi e-postaları görebileceği | 3 |
| [`Email Scenario Attachments`](#email-scenario-attachments) | E-posta senaryosunun varsayılan ekleri | 5 |
| [`User Task Group Member`](#user-task-group-member) | Görev grubunun üyeleri | 3 |
| [`User Login`](#user-login) | Kullanıcıların ilk ve son oturum tarihleri | 4 |
| [`User Plan`](#user-plan) | Kullanıcıların lisans planları | 5 |
| [`Plan`](#plan) | Lisans planları | 3 |
| [`Default Permission Set In Plan`](#default-permission-set-in-plan) | Lisans planının varsayılan yetki kümeleri | 6 |
| [`Custom Permission Set In Plan`](#custom-permission-set-in-plan) | Lisans planına şirketin eklediği yetki kümeleri | 8 |
| [`Security Group`](#security-group) | Yetki verilen Microsoft Entra veya Windows grupları | 4 |
| [`Experience Tier Setup`](#experience-tier-setup) | Şirketin deneyim düzeyi (Essentials, Premium) | 7 |
| [`Cue Setup`](#cue-setup) | Rol merkezi göstergelerinin renk eşikleri | 11 |
| [`Word Template`](#word-template) | Word şablonları | 7 |
| [`Word Template Field`](#word-template-field) | Word şablonunun alanları | 5 |
| [`Word Templates Table`](#word-templates-table) | Word şablonu oluşturulabilen tablolar | 2 |
| [`Word Templates Related Table`](#word-templates-related-table) | Word şablonunun ilişkili tabloları | 8 |
| [`Excel Template Storage`](#excel-template-storage) | Mali tabloların Excel şablon dosyaları | 3 |
| [`Translation`](#translation) | Kayıtlardaki metin alanlarının çevirileri | 6 |
| [`Object Translation`](#object-translation) | Rapor gibi nesnelerin ad çevirileri | 6 |
| [`Recurrence Schedule`](#recurrence-schedule) | Yineleme zamanlamaları | 18 |
| [`Retention Policy Log Entry`](#retention-policy-log-entry) | Veri saklama işinin günlüğü | 6 |
| [`Retention Policy Allowed Table`](#retention-policy-allowed-table) | Veri saklama kuralı tanımlanabilen tablolar | 7 |
| [`Table Information Cache`](#table-information-cache) | Tabloların kayıt sayısı ve boyutu | 12 |
| [`Upgrade Tags`](#upgrade-tags) | Sürüm güncellemesinde çalışan veri dönüşümleri | 4 |
| [`OAuth 2.0 Setup`](#oauth-20-setup) | OAuth 2.0 bağlantı ayarları | 25 |
| [`Data Privacy Records`](#data-privacy-records) | Gizlilik isteği için derlenen kişisel veriler | 7 |
| [`Persistent Blob`](#persistent-blob) | Kalıcı dosya içerikleri | 2 |
| [`File Scenario`](#file-scenario) | Dosya senaryosuna göre kullanılan depolama hesabı | 3 |

## User Setup

Kullanıcı ayarları: kayıt tarihi aralığı, onay limitleri, temsilci kodu

> Tablo numarası 91. SQL adı: Business Central'da `[ŞİRKET ADI$User Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$User Setup]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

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
| `License Type` | Option |  | Lisans türü (0 Tam kullanıcı, 1 Sınırlı kullanıcı, 2 Yalnızca cihaz kullanıcısı, 3 Windows grubu, 4 Dış kullanıcı, 5 Dış yönetici, 6 Dış muhasebeci, 7 Uygulama, 8 Microsoft Entra grubu); FlowField, SQL'de yok, kaynağı User | 31 |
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
| `Auto Contract Billing` | Boolean |  | Sözleşmeleri otomatik faturalama yetkisi; Subscription Billing eklentisi | 8000 |
| `Sustainability Manager` | Boolean |  | Sürdürülebilirlik yöneticisi; Sustainability eklentisi | 6210 |
| `Unlimited Expense Approval` | Boolean |  | Sınırsız masraf onayı; Expense Agent eklentisi | 6900 |
| `Expense Amount Approval Limit` | Decimal |  | Masraf onay limiti; Expense Agent eklentisi | 6901 |
| `Interim Approver ID` | Code | 50 | Ara onaylayan kullanıcı; Expense Agent eklentisi | 6902 |
| `Employee No.` | Code | 20 | Çalışan numarası; Expense Agent eklentisi | 6903 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Approver ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Substitute` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Sales Resp. Ctr. Filter` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Purchase Resp. Ctr. Filter` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Service Resp. Ctr. Filter` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Interim Approver ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Employee No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |

## Approval Entry

Onay istekleri

> Tablo numarası 454. SQL adı: Business Central'da `[ŞİRKET ADI$Approval Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Approval Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 boş, 7 Ödeme, 20400 Kalite muayenesi) | 2 |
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
| `Due Date` | Date |  | Onay için son tarih | 14 |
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
| `Sender ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Approver ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Last Modified By User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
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
| `Sender ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Approver ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Last Modified By ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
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
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 boş, 7 Ödeme, 20400 Kalite muayenesi) | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `User ID` | Code | 50 | Kullanıcı | 5 |
| `Date and Time` | DateTime |  | Tarih ve saat | 6 |
| `Comment` | Text | 80 | Yorum | 7 |
| `Record ID to Approve` | RecordId |  | Onaylanacak kaydın RecordID değeri | 8 |
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Category` | [`Workflow Category`](#workflow-category) | Code ile eşleşir |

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
| `Type` | Option |  | Tür (0 Olay, 1 Yanıt, 2 Alt iş akışı) | 13 |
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
| `Argument` | [`Workflow Step Argument`](#workflow-step-argument) | ID ile eşleşir; Type = Type |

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
| `Created By User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Last Modified By User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Function Name` | [`Workflow Event`](#workflow-event) | Function Name ile eşleşir; Type = Event iken |
| `Function Name` | [`Workflow Response`](#workflow-response) | Function Name ile eşleşir; Type = Response iken |
| `Argument` | [`Workflow Step Argument`](#workflow-step-argument) | ID ile eşleşir; Type = Type |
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
| `Created By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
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
| `Report Output Type` | Enum |  | Rapor çıktı türü (0 PDF, 1 Word, 2 Excel, 3 Yazdır, 4 Yok (yalnızca işlem)) | 10 |
| `Maximum No. of Attempts to Run` | Integer |  | En çok deneme sayısı | 11 |
| `No. of Attempts to Run` | Integer |  | Deneme sayısı | 12 |
| `Status` | Option |  | Durum (0 Hazır, 1 İşlemde, 2 Hata, 3 Beklemede, 4 Bitti, 5 Hareketsizlik nedeniyle beklemede, 6 Bekliyor) | 13 |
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
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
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
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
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
| `Primary Key` | Text | 250 | Değişen kaydın anahtarı (metin olarak) | 12 |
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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Error Message

Hata iletileri

> Tablo numarası 700. SQL adı: Business Central'da `[ŞİRKET ADI$Error Message$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Error Message]`.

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
| `Reg. Err. Msg. System ID` | Guid |  | Hata defterindeki iletinin SystemId değeri | 23 |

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

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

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
| `Created By User ID` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `Released By User ID` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `Last Modified By User ID` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Data Exchange Type` | [`Data Exchange Type`](23-veri-entegrasyon.md#data-exchange-type) | Code ile eşleşir |
| `OCR Service Doc. Template Code` | [`OCR Service Document Template`](#ocr-service-document-template) | Code ile eşleşir |
| `Vendor Id` | [`Vendor`](03-satici.md#vendor) | SystemId ile eşleşir |

## Incoming Document Attachment

Gelen belgelerin dosyaları

> Tablo numarası 133. SQL adı: Business Central'da `[ŞİRKET ADI$Incoming Document Attachment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Incoming Document Attachment]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Enforced Digital Vouchers `$e2ae191d-8829-44c3-a373-3749a2742d4e`.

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
| `Is E-Document` | Boolean |  | E-belge mi; Enforced Digital Vouchers eklentisi | 5583 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Incoming Document Entry No.` | [`Incoming Document`](#incoming-document) | Entry No. ile eşleşir |

## Document Attachment

Kart ve belgelere eklenen dosyalar

> Tablo numarası 1173. SQL adı: Business Central'da `[ŞİRKET ADI$Document Attachment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Document Attachment]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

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
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 KDV beyanı gönderimi, 7 KDV beyanı yanıtı, 20 Servis sözleşmesi teklifi, 21 Servis sözleşmesi, 61 Benzetim üretim emri, 62 Planlı üretim emri, 63 Kesin planlı üretim emri, 64 Serbest üretim emri, 65 Tamamlanmış üretim emri, 6900 Giderler) | 13 |
| `Line No.` | Integer |  | Satır numarası | 14 |
| `VAT Report Config. Code` | Enum |  | KDV raporu yapılandırma kodu (0 AB satış listesi, 1 KDV beyannamesi, 2 Intrastat raporu, 5010 Hizmet beyanı) | 15 |
| `Document Flow Service` | Boolean |  | Servis belgelerine taşınsın | 20 |
| `Document Flow Production` | Boolean |  | Üretim belgelerine taşınsın | 21 |
| `E-Document Attachment` | Boolean |  | E-belge eki; E-Document Core eklentisi | 6360 |
| `E-Document Entry No.` | Integer |  | E-belge kayıt numarası; E-Document Core eklentisi | 6361 |
| `No Receipt Declaration` | Boolean |  | Fişsiz masraf beyanı; Expense Agent eklentisi | 6901 |
| `System Generated` | Boolean |  | Sistem oluşturdu; Expense Agent eklentisi | 6902 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Attached By` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `VAT Report Config. Code` | [`VAT Reports Configuration`](17-kdv-vergi.md#vat-reports-configuration) | VAT Report Type ile eşleşir |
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
| `Created By` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `Assigned To` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `Completed By` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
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

## Workflow Step Argument

İş akışı adımının ayarları (onaylayan, vade, bildirim)

> Tablo numarası 1523. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Step Argument$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Step Argument]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `Type` | Option |  | Tür (0 Olay, 1 Yanıt) | 2 |
| `General Journal Template Name` | Code | 10 | Genel günlük şablonu adı | 3 |
| `General Journal Batch Name` | Code | 10 | Genel günlük grubu adı | 4 |
| `Notification User ID` | Code | 50 | Bildirim gönderilecek kullanıcı | 5 |
| `Notification User License Type` | Option |  | Bildirim kullanıcısının lisans türü (0 Tam kullanıcı, 1 Sınırlı kullanıcı, 2 Yalnızca cihaz kullanıcısı, 3 Windows grubu, 4 Dış kullanıcı); FlowField, SQL'de yok, kaynağı User | 6 |
| `Response Function Name` | Code | 128 | Yanıt işlevinin adı | 7 |
| `Notify Sender` | Boolean |  | Gönderene de bildir | 8 |
| `Link Target Page` | Integer |  | Bağlantının açacağı sayfa | 9 |
| `Custom Link` | Text | 250 | Özel bağlantı | 10 |
| `Event Conditions` | Blob |  | Olay koşulları (süzgeç, XML) | 11 |
| `Approver Type` | Enum |  | Onaylayan türü (0 Satış temsilcisi/satınalmacı, 1 Onaylayan, 2 İş akışı kullanıcı grubu) | 12 |
| `Approver Limit Type` | Enum |  | Onay limiti türü (0 Onaylayan zinciri, 1 Doğrudan onaylayan, 2 İlk yetkili onaylayan, 3 Belirli onaylayan) | 13 |
| `Workflow User Group Code` | Code | 20 | İş akışı kullanıcı grubu kodu | 14 |
| `Due Date Formula` | DateFormula |  | Onay vadesi formülü | 15 |
| `Message` | Text | 250 | İleti | 16 |
| `Delegate After` | Option |  | Devretme süresi (0 Hiçbir zaman, 1 1 gün, 2 2 gün, 3 5 gün) | 17 |
| `Show Confirmation Message` | Boolean |  | Onay iletisi göster | 18 |
| `Table No.` | Integer |  | Tablo numarası | 19 |
| `Field No.` | Integer |  | Alan numarası | 20 |
| `Field Caption` | Text | 80 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 21 |
| `Approver User ID` | Code | 50 | Onaylayacak kullanıcı | 22 |
| `Response Type` | Option |  | Yanıt türü (0 Beklenmiyor, 1 Kullanıcı kodu) | 23 |
| `Response User ID` | Code | 50 | Yanıt verecek kullanıcı | 24 |
| `Notification Entry Type` | Enum |  | Bildirim kaydı türü (0 Yeni kayıt, 1 Onay, 2 Gecikti) | 25 |
| `Response Option Group` | Code | 20 | Yanıt seçenek grubu; FlowField, SQL'de yok, kaynağı Workflow Response | 100 |
| `E-Document Service` | Code | 20 | E-belge hizmeti; E-Document Core eklentisi | 6134 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Type` | [`Workflow Step`](#workflow-step) | Type ile eşleşir; Argument = ID |
| `General Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `General Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = General Journal Template Name |
| `Notification User ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Response Function Name` | [`Workflow Response`](#workflow-response) | Function Name ile eşleşir |
| `Workflow User Group Code` | [`Workflow User Group`](#workflow-user-group) | Code ile eşleşir |
| `Approver User ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Response User ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `E-Document Service` | [`E-Document Service`](22-e-belge.md#e-document-service) | Code ile eşleşir |

## Workflow Step Argument Archive

Tamamlanan iş akışı adımlarının ayarları

> Tablo numarası 1531. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Step Argument Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Step Argument Archive]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `Type` | Option |  | Tür (0 Olay, 1 Yanıt) | 2 |
| `General Journal Template Name` | Code | 10 | Genel günlük şablonu adı | 3 |
| `General Journal Batch Name` | Code | 10 | Genel günlük grubu adı | 4 |
| `Notification User ID` | Code | 50 | Bildirim gönderilecek kullanıcı | 5 |
| `Notification User License Type` | Option |  | Bildirim kullanıcısının lisans türü (0 Tam kullanıcı, 1 Sınırlı kullanıcı, 2 Yalnızca cihaz kullanıcısı, 3 Windows grubu, 4 Dış kullanıcı); FlowField, SQL'de yok, kaynağı User | 6 |
| `Response Function Name` | Code | 128 | Yanıt işlevinin adı | 7 |
| `Link Target Page` | Integer |  | Bağlantının açacağı sayfa | 9 |
| `Custom Link` | Text | 250 | Özel bağlantı | 10 |
| `Event Conditions` | Blob |  | Olay koşulları (süzgeç, XML) | 11 |
| `Approver Type` | Enum |  | Onaylayan türü (0 Satış temsilcisi/satınalmacı, 1 Onaylayan, 2 İş akışı kullanıcı grubu) | 12 |
| `Approver Limit Type` | Enum |  | Onay limiti türü (0 Onaylayan zinciri, 1 Doğrudan onaylayan, 2 İlk yetkili onaylayan, 3 Belirli onaylayan) | 13 |
| `Workflow User Group Code` | Code | 20 | İş akışı kullanıcı grubu kodu | 14 |
| `Due Date Formula` | DateFormula |  | Onay vadesi formülü | 15 |
| `Message` | Text | 250 | İleti | 16 |
| `Delegate After` | Option |  | Devretme süresi (0 Hiçbir zaman, 1 1 gün, 2 2 gün, 3 5 gün) | 17 |
| `Show Confirmation Message` | Boolean |  | Onay iletisi göster | 18 |
| `Table No.` | Integer |  | Tablo numarası | 19 |
| `Field No.` | Integer |  | Alan numarası | 20 |
| `Field Caption` | Text | 80 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 21 |
| `Approver User ID` | Code | 50 | Onaylayacak kullanıcı | 22 |
| `Response Type` | Option |  | Yanıt türü (0 Beklenmiyor, 1 Kullanıcı kodu) | 23 |
| `Response User ID` | Code | 50 | Yanıt verecek kullanıcı | 24 |
| `Response Option Group` | Code | 20 | Yanıt seçenek grubu; FlowField, SQL'de yok, kaynağı Workflow Response | 100 |
| `Original Record ID` | RecordId |  | Özgün kaydın RecordID değeri | 200 |
| `E-Document Service` | Code | 20 | E-belge hizmeti; E-Document Core eklentisi | 6134 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `E-Document Service` | [`E-Document Service`](22-e-belge.md#e-document-service) | Code ile eşleşir |

## Workflow Step Instance Archive

Tamamlanan iş akışlarının adımları

> Tablo numarası 1530. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Step Instance Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Step Instance Archive]`.

**Birincil anahtar:** `ID`, `Workflow Code`, `Workflow Step ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `Workflow Code` | Code | 20 | İş akışı kodu | 2 |
| `Workflow Step ID` | Integer |  | İş akışı adımı numarası | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Entry Point` | Boolean |  | Giriş noktası | 9 |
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
| `Last Modified By User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Workflow Rule

Alan değişikliğini izleyen iş akışı koşulları

> Tablo numarası 1524. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Rule$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Rule]`.

**Birincil anahtar:** `Workflow Code`, `Workflow Step ID`, `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Field No.` | Integer |  | Alan numarası | 3 |
| `Operator` | Option |  | Karşılaştırma işleci (0 Arttı, 1 Azaldı, 2 Değişti) | 4 |
| `Workflow Code` | Code | 20 | İş akışı kodu | 8 |
| `Workflow Step ID` | Integer |  | İş akışı adımı numarası | 9 |
| `Field Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 10 |
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Workflow Code` | [`Workflow`](#workflow) | Code ile eşleşir |
| `Workflow Step ID` | [`Workflow Step`](#workflow-step) | ID ile eşleşir; Workflow Code = Workflow Code |

## Workflow Category

İş akışı kategorileri

> Tablo numarası 1508. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Category$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Category]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Workflow - Record Change

Onay bekleyen alan değişiklikleri

> Tablo numarası 1525. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow - Record Change$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow - Record Change]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Table No.` | Integer |  | Tablo numarası | 2 |
| `Field No.` | Integer |  | Alan numarası | 3 |
| `Old Value` | Text | 250 | Eski değer | 4 |
| `New Value` | Text | 250 | Yeni değer | 5 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 6 |
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 7 |
| `Field Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 8 |
| `Inactive` | Boolean |  | Etkin değil | 9 |

## Workflow Record Change Archive

Sonuçlanan alan değişiklikleri

> Tablo numarası 1526. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Record Change Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Record Change Archive]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Table No.` | Integer |  | Tablo numarası | 2 |
| `Field No.` | Integer |  | Alan numarası | 3 |
| `Old Value` | Text | 250 | Eski değer | 4 |
| `New Value` | Text | 250 | Yeni değer | 5 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 6 |
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 7 |
| `Inactive` | Boolean |  | Etkin değil | 9 |

## Workflow - Table Relation

İş akışında tabloları birbirine bağlayan alanlar

> Tablo numarası 1505. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow - Table Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow - Table Relation]`.

**Birincil anahtar:** `Table ID`, `Field ID`, `Related Table ID`, `Related Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Field ID` | Integer |  | Alan numarası | 2 |
| `Related Table ID` | Integer |  | İlişkili tablo numarası | 3 |
| `Related Field ID` | Integer |  | İlişkili alan numarası | 4 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 5 |
| `Field Caption` | Text | 250 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 6 |
| `Related Table Caption` | Text | 250 | İlişkili tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 7 |
| `Related Field Caption` | Text | 250 | İlişkili alan adı; FlowField, SQL'de yok, kaynağı Field | 8 |

## Workflow Table Relation Value

Çalışan iş akışında bağlantı alanlarının değerleri

> Tablo numarası 1506. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Table Relation Value$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Table Relation Value]`.

**Birincil anahtar:** `Workflow Step Instance ID`, `Workflow Code`, `Workflow Step ID`, `Table ID`, `Field ID`, `Related Table ID`, `Related Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 1 |
| `Workflow Code` | Code | 20 | İş akışı kodu | 2 |
| `Workflow Step ID` | Integer |  | İş akışı adımı numarası | 3 |
| `Table ID` | Integer |  | Tablo numarası | 4 |
| `Field ID` | Integer |  | Alan numarası | 5 |
| `Related Table ID` | Integer |  | İlişkili tablo numarası | 6 |
| `Related Field ID` | Integer |  | İlişkili alan numarası | 7 |
| `Value` | Text | 250 | Değer | 8 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 9 |

## WF Event/Response Combination

Hangi olaydan sonra hangi yanıtın gelebileceği

> Tablo numarası 1509. SQL adı: Business Central'da `[ŞİRKET ADI$WF Event_Response Combination$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$WF Event_Response Combination]`.

**Birincil anahtar:** `Type`, `Function Name`, `Predecessor Type`, `Predecessor Function Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Option |  | Tür (0 Olay, 1 Yanıt) | 1 |
| `Function Name` | Code | 128 | İşlev adı | 2 |
| `Predecessor Type` | Option |  | Önceki öğenin türü (0 Olay, 1 Yanıt) | 3 |
| `Predecessor Function Name` | Code | 128 | Önceki işlevin adı | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Function Name` | [`Workflow Event`](#workflow-event) | Function Name ile eşleşir; Type = Event iken |
| `Function Name` | [`Workflow Response`](#workflow-response) | Function Name ile eşleşir; Type = Response iken |
| `Predecessor Function Name` | [`Workflow Event`](#workflow-event) | Function Name ile eşleşir; Predecessor Type = Event iken |
| `Predecessor Function Name` | [`Workflow Response`](#workflow-response) | Function Name ile eşleşir; Predecessor Type = Response iken |

## Workflow Event Queue

Sırada bekleyen iş akışı olayları

> Tablo numarası 1522. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Event Queue$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Event Queue]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Session ID` | Integer |  | Oturum numarası | 2 |
| `Step Record ID` | RecordId |  | Bekleyen adımın RecordID değeri | 3 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 4 |
| `Status` | Option |  | Durum (0 Sırada, 1 Çalışıyor, 2 Çalıştı) | 5 |
| `Record Index` | Integer |  | Kaydın bellekteki sırası | 6 |
| `xRecord Index` | Integer |  | Önceki kaydın bellekteki sırası | 7 |

## Workflow Webhook Entry

Power Automate gibi dış iş akışlarına gönderilen onaylar

> Tablo numarası 467. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Webhook Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Webhook Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 3 |
| `Initiated By User ID` | Code | 50 | Başlatan kullanıcı | 5 |
| `Response` | Option |  | Alınan yanıt (0 Beklenmiyor, 1 Bekliyor, 2 İptal, 3 Devam, 4 Reddet) | 7 |
| `Response Argument` | Guid |  | Yanıtın bağımsız değişkeni (GUID) | 8 |
| `Date-Time Initiated` | DateTime |  | Başlatma zamanı | 9 |
| `Last Date-Time Modified` | DateTime |  | Son değişiklik zamanı | 11 |
| `Last Modified By User ID` | Code | 50 | Son değiştiren kullanıcı | 13 |
| `Data ID` | Guid |  | İlgili kaydın kimliği | 15 |
| `Record ID` | RecordId |  | Kaydın RecordID değeri | 17 |

## Workflow Webhook Notification

Dış iş akışına gönderilen bildirimler

> Tablo numarası 468. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Webhook Notification$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Webhook Notification]`.

**Birincil anahtar:** `Notification No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Notification No.` | Integer |  | Bildirim numarası | 1 |
| `Workflow Step Instance ID` | Guid |  | İş akışı adımı örneği (GUID) | 2 |
| `Date-Time Created` | DateTime |  | Oluşturma zamanı | 3 |
| `Created By User ID` | Code | 50 | Oluşturan kullanıcı | 4 |
| `Status` | Option |  | Durum (0 Bekliyor, 1 Gönderildi, 2 Başarısız) | 5 |
| `Error Message` | Text | 250 | Hata iletisi | 6 |
| `Error Details` | Blob |  | Hata ayrıntısı | 7 |

## Workflow Webhook Subscription

Dış iş akışlarının abonelikleri

> Tablo numarası 469. SQL adı: Business Central'da `[ŞİRKET ADI$Workflow Webhook Subscription$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Workflow Webhook Subscription]`.

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Guid |  | Kayıt kimliği (GUID) | 1 |
| `WF Definition Id` | Code | 20 | Dış iş akışı tanımının kimliği | 2 |
| `Conditions` | Blob |  | Koşullar | 3 |
| `Notification Url` | Blob |  | Bildirim adresi | 4 |
| `Enabled` | Boolean |  | Etkin | 5 |
| `User Id` | Code | 50 | Kullanıcı | 6 |
| `Client Id` | Guid |  | Uygulama (istemci) kimliği | 7 |
| `Client Type` | Text | 50 | İstemci türü | 8 |
| `Event Code` | Code | 128 | Olay kodu | 9 |
| `Created Date` | DateTime |  | Oluşturma tarihi | 10 |

## Overdue Approval Entry

Gecikmiş onaylar için gönderilen hatırlatmalar

> Tablo numarası 458. SQL adı: Business Central'da `[ŞİRKET ADI$Overdue Approval Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Overdue Approval Entry]`.

**Birincil anahtar:** `Table ID`, `Document Type`, `Document No.`, `Sequence No.`, `Sent Date`, `Sent Time`, `Record ID to Approve`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Document Type` | Enum |  | Belge türü (0 Teklif, 1 Sipariş, 2 Fatura, 3 Alacak dekontu, 4 Çerçeve sipariş, 5 İade siparişi, 6 boş, 7 Ödeme, 20400 Kalite muayenesi) | 2 |
| `Document No.` | Code | 20 | Belge numarası | 3 |
| `Sent to ID` | Code | 50 | Gönderilen kullanıcı | 4 |
| `Sent Time` | Time |  | Gönderme saati | 5 |
| `Sent Date` | Date |  | Gönderme tarihi | 6 |
| `E-Mail` | Text | 100 | E-posta | 7 |
| `Sent to Name` | Text | 30 | Gönderilen kişinin adı | 8 |
| `Sequence No.` | Integer |  | Sıra numarası | 9 |
| `Due Date` | Date |  | Vade tarihi | 10 |
| `Approver ID` | Code | 50 | Onaylayacak kullanıcı | 11 |
| `Approval Code` | Code | 20 | Onay kodu | 12 |
| `Approval Type` | Enum |  | Onay türü (0 İş akışı kullanıcı grubu, 1 Satış/satınalma temsilcisi, 2 Onaylayan) | 13 |
| `Limit Type` | Enum |  | Limit türü (0 Onay limitleri, 1 Kredi limitleri, 2 Talep limitleri, 3 Limitsiz) | 14 |
| `Record ID to Approve` | RecordId |  | Onaylanacak kaydın RecordID değeri | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Document Type = Document Type; Table ID = 36 iken |
| `Document No.` | [`Purchase Header`](06-satinalma.md#purchase-header) | No. ile eşleşir; Document Type = Document Type; Table ID = 38 iken |
| `Sent to ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Approver ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Notification Schedule

Kullanıcıya bildirim gönderme zamanı

> Tablo numarası 1513. SQL adı: Business Central'da `[ŞİRKET ADI$Notification Schedule$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Notification Schedule]`.

**Birincil anahtar:** `User ID`, `Notification Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Code | 50 | Kullanıcı | 1 |
| `Notification Type` | Enum |  | Bildirim türü (0 Yeni kayıt, 1 Onay, 2 Gecikti) | 2 |
| `Recurrence` | Enum |  | Yineleme (0 Hemen, 1 Günlük, 2 Haftalık, 3 Aylık) | 3 |
| `Time` | Time |  | Saat | 4 |
| `Daily Frequency` | Option |  | Günlük sıklık (0 Haftanın günü, 1 Günlük) | 5 |
| `Monday` | Boolean |  | Pazartesi günü | 6 |
| `Tuesday` | Boolean |  | Salı günü | 7 |
| `Wednesday` | Boolean |  | Çarşamba günü | 8 |
| `Thursday` | Boolean |  | Perşembe günü | 9 |
| `Friday` | Boolean |  | Cuma günü | 10 |
| `Saturday` | Boolean |  | Cumartesi günü | 11 |
| `Sunday` | Boolean |  | Pazar günü | 12 |
| `Date of Month` | Integer |  | Ayın hangi günü | 13 |
| `Monthly Notification Date` | Option |  | Aylık bildirim günü (0 İlk iş günü, 1 Son iş günü, 2 Özel) | 14 |
| `Last Scheduled Job` | Guid |  | Son zamanlanan iş | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User Setup`](#user-setup) | User ID ile eşleşir |
| `Last Scheduled Job` | [`Job Queue Entry`](#job-queue-entry) | ID ile eşleşir |

## Sent Notification Entry

Gönderilmiş bildirimler

> Tablo numarası 1514. SQL adı: Business Central'da `[ŞİRKET ADI$Sent Notification Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sent Notification Entry]`.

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
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 9 |
| `Created By` | Code | 50 | Oluşturan kullanıcı | 10 |
| `Sent Date-Time` | DateTime |  | Gönderme zamanı | 11 |
| `Notification Content` | Blob |  | Bildirimin içeriği | 12 |
| `Notification Method` | Enum |  | Bildirim yöntemi (0 E-posta, 1 Not) | 13 |
| `Aggregated with Entry` | Integer |  | Birleştirildiği bildirim numarası | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Created By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Aggregated with Entry` | [`Sent Notification Entry`](#sent-notification-entry) | ID ile eşleşir |

## My Notifications

Kullanıcının açtığı ve kapattığı bildirimler

> Tablo numarası 1518. SQL adı: Business Central'da `[ŞİRKET ADI$My Notifications$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$My Notifications]`.

**Birincil anahtar:** `User Id`, `Notification Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User Id` | Code | 50 | Kullanıcı | 1 |
| `Notification Id` | Guid |  | Bildirim kimliği | 2 |
| `Apply to Table Id` | Integer |  | Uygulanan tablo numarası | 3 |
| `Enabled` | Boolean |  | Etkin | 4 |
| `Apply to Table Filter` | Blob |  | Uygulanan tablo süzgeci | 5 |
| `Name` | Text | 128 | Ad | 6 |
| `Description` | Blob |  | Açıklama | 7 |

## Job Queue Notification Setup

İş kuyruğu hata bildirimi ayarı (tek satır)

> Tablo numarası 9066. SQL adı: Business Central'da `[ŞİRKET ADI$Job Queue Notification Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Queue Notification Setup]`.

**Birincil anahtar:** 

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Integer |  | Kayıt numarası | 1 |
| `NotifyUserInitiatingTask` | Boolean |  | İşi başlatan kullanıcıya bildir | 2 |
| `NotifyJobQueueAdmin` | Boolean |  | İş kuyruğu yöneticisine bildir | 3 |
| `InProductNotification` | Boolean |  | Program içinde bildir | 4 |
| `PowerAutomateFlowNotification` | Boolean |  | Power Automate akışıyla bildir | 5 |
| `NotifyWhenJobFailed` | Boolean |  | İş hata verince bildir | 6 |
| `NotifyAfterThreshold` | Boolean |  | Eşik aşılınca bildir | 7 |
| `Threshold1` | Decimal |  | 1. eşik | 8 |
| `Threshold2` | Decimal |  | 2. eşik | 9 |

## Job Queue Notified Admin

İş kuyruğu hatası bildirilen yöneticiler

> Tablo numarası 9067. SQL adı: Business Central'da `[ŞİRKET ADI$Job Queue Notified Admin$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Queue Notified Admin]`.

**Birincil anahtar:** 

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User Name` | Code | 50 | Kullanıcı adı | 1 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User Name` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Incoming Document Approver

Gelen belgeleri onaylayabilen kullanıcılar

> Tablo numarası 132. SQL adı: Business Central'da `[ŞİRKET ADI$Incoming Document Approver$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Incoming Document Approver]`.

**Birincil anahtar:** `User ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Guid |  | Kullanıcı | 1 |

## Incoming Documents Setup

Gelen belge kurulumu (tek satır)

> Tablo numarası 131. SQL adı: Business Central'da `[ŞİRKET ADI$Incoming Documents Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Incoming Documents Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `General Journal Template Name` | Code | 10 | Genel günlük şablonu adı | 2 |
| `General Journal Batch Name` | Code | 10 | Genel günlük grubu adı | 3 |
| `Require Approval To Create` | Boolean |  | Belge oluşturmak için onay zorunlu | 5 |
| `Require Approval To Post` | Boolean |  | Kaydetmek için onay zorunlu | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `General Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `General Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = General Journal Template Name |

## OCR Service Setup

OCR hizmeti kurulumu (tek satır)

> Tablo numarası 1270. SQL adı: Business Central'da `[ŞİRKET ADI$OCR Service Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$OCR Service Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `User Name` | Text | 50 | Kullanıcı adı | 2 |
| `Password Key` | Guid |  | Parolanın saklama kimliği | 3 |
| `Sign-up URL` | Text | 250 | Kayıt olma adresi | 4 |
| `Service URL` | Text | 250 | Hizmet adresi | 5 |
| `Sign-in URL` | Text | 250 | Oturum açma adresi | 6 |
| `Authorization Key` | Guid |  | Yetki anahtarının saklama kimliği | 7 |
| `Customer Name` | Text | 80 | Müşteri adı | 8 |
| `Customer ID` | Text | 50 | Müşteri kimliği | 9 |
| `Customer Status` | Text | 30 | Müşteri durumu | 10 |
| `Organization ID` | Text | 50 | Kuruluş kimliği | 11 |
| `Default OCR Doc. Template` | Code | 20 | Varsayılan OCR belge şablonu | 12 |
| `Enabled` | Boolean |  | Etkin | 13 |
| `Master Data Sync Enabled` | Boolean |  | Kart verileri eşitleniyor | 14 |
| `Master Data Last Sync` | DateTime |  | Kart verilerinin son eşitlenme zamanı | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Default OCR Doc. Template` | [`OCR Service Document Template`](#ocr-service-document-template) | Code ile eşleşir |

## OCR Service Document Template

OCR belge şablonları

> Tablo numarası 1271. SQL adı: Business Central'da `[ŞİRKET ADI$OCR Service Document Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$OCR Service Document Template]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |

## Doc. Exch. Service Setup

Belge alışverişi hizmeti kurulumu (tek satır)

> Tablo numarası 1275. SQL adı: Business Central'da `[ŞİRKET ADI$Doc_ Exch_ Service Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Doc_ Exch_ Service Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Sign-up URL` | Text | 250 | Kayıt olma adresi | 4 |
| `Service URL` | Text | 250 | Hizmet adresi | 5 |
| `Sign-in URL` | Text | 250 | Oturum açma adresi | 6 |
| `User Agent` | Text | 30 | İstemci tanımı (User Agent) | 12 |
| `Client Id` | Text | 250 | Uygulama (istemci) kimliği | 13 |
| `Client Secret Key` | Guid |  | İstemci gizli bilgisinin saklama anahtarı | 14 |
| `Redirect URL` | Text | 250 | Yönlendirme adresi | 15 |
| `Auth URL` | Text | 250 | Kimlik doğrulama adresi | 16 |
| `Token URL` | Text | 250 | Belirteç adresi | 17 |
| `Access Token Key` | Guid |  | Erişim belirtecinin saklama anahtarı | 18 |
| `Refresh Token Key` | Guid |  | Yenileme belirtecinin saklama anahtarı | 19 |
| `Enabled` | Boolean |  | Etkin | 20 |
| `Log Web Requests` | Boolean |  | Web isteklerini günlüğe yaz | 21 |
| `Token Subject` | Text | 250 | Belirtecin sahibi | 24 |
| `Token Issued At` | DateTime |  | Belirtecin veriliş zamanı | 25 |
| `Id Token` | Text | 1024 | Kimlik belirtecinin saklama anahtarı | 27 |
| `Token Expired` | Boolean |  | Belirtecin süresi doldu | 28 |

## Report Inbox

Arka planda çalışan raporların çıktıları

> Tablo numarası 477. SQL adı: Business Central'da `[ŞİRKET ADI$Report Inbox$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Report Inbox]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `User ID` | Text | 65 | Kullanıcı | 2 |
| `Report Output` | Blob |  | Rapor çıktısı | 3 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 4 |
| `Job Queue Log Entry ID` | Guid |  | İş kuyruğu günlük kaydı kaydının SystemId değeri | 5 |
| `Output Type` | Enum |  | Çıktı türü (0 PDF, 1 Word, 2 Excel, 3 ZIP) | 6 |
| `Description` | Text | 250 | Açıklama | 7 |
| `Report ID` | Integer |  | Rapor numarası | 8 |
| `Report Name` | Text | 250 | Raporun adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 9 |
| `Read` | Boolean |  | Okundu | 10 |

## Email Message Attachment

E-posta ekleri

> Tablo numarası 8904. SQL adı: `[ŞİRKET ADI$Email Message Attachment$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Kayıt numarası | 1 |
| `Email Message Id` | Guid |  | E-posta iletisi numarası | 2 |
| `Attachment Name` | Text | 250 | Ek adı | 4 |
| `Content Type` | Text | 250 | İçerik türü | 5 |
| `InLine` | Boolean |  | Gövde içinde gösterilir | 6 |
| `Content Id` | Text | 40 | İçerik kimliği | 7 |
| `Length` | Integer |  | Uzunluk | 8 |
| `Data` | Media |  | Ek verisi | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Email Message Id` | [`Email Message`](#email-message) | Id ile eşleşir |

## Email Related Record

E-postanın ilgili olduğu kayıtlar

> Tablo numarası 8909. SQL adı: `[ŞİRKET ADI$Email Related Record$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Table Id`, `System Id`, `Email Message Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Email Message Id` | Guid |  | E-posta iletisi numarası | 1 |
| `Table Id` | Integer |  | Tablo numarası | 2 |
| `System Id` | Guid |  | İlgili kaydın SystemId değeri | 3 |
| `Relation Type` | Enum |  | İlişki türü (0 Asıl kaynak, 1 İlişkili kayıt) | 4 |
| `Relation Origin` | Enum |  | İlişkinin kaynağı (0 E-posta yazılırken, 1 Adres seçilirken) | 5 |

## Email Error

E-posta gönderim hataları

> Tablo numarası 8901. SQL adı: `[ŞİRKET ADI$Email Error$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Integer |  | Kayıt numarası | 1 |
| `Outbox Id` | BigInteger |  | Giden kutusu kayıt numarası | 2 |
| `Error Message` | Blob |  | Hata iletisi | 3 |
| `Error Callstack` | Blob |  | Hata çağrı yığını | 4 |
| `Error Timestamp` | DateTime |  | Hata zamanı | 5 |
| `Retry No.` | Integer |  | Yeniden deneme numarası | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Outbox Id` | [`Email Outbox`](#email-outbox) | Id ile eşleşir |

## Email Retry

E-posta yeniden gönderme denemeleri

> Tablo numarası 8890. SQL adı: `[ŞİRKET ADI$Email Retry$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Kayıt numarası | 1 |
| `Message Id` | Guid |  | İletinin kimliği | 2 |
| `Account Id` | Guid |  | E-posta hesabının kimliği | 3 |
| `Connector` | Enum |  | Bağlayıcı | 4 |
| `User Security Id` | Guid |  | Kullanıcının güvenlik numarası (GUID) | 5 |
| `Description` | Text | 2048 | Açıklama | 6 |
| `Status` | Enum |  | Durum (0 boş, 1 Taslak, 2 Bekliyor, 3 İşleniyor, 4 Başarısız) | 7 |
| `Task Scheduler Id` | Guid |  | Zamanlanmış görev numarası | 8 |
| `Sender` | Code | 50 | Gönderen; FlowField, SQL'de yok, kaynağı User | 9 |
| `Date Queued` | DateTime |  | Kuyruğa giriş zamanı | 10 |
| `Date Failed` | DateTime |  | Başarısız olma zamanı | 11 |
| `Send From` | Text | 250 | Gönderen adres | 12 |
| `Error Message` | Text | 2048 | Hata iletisi | 13 |
| `Date Sending` | DateTime |  | Gönderme zamanı | 14 |
| `Retry No.` | Integer |  | Yeniden deneme numarası | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Message Id` | [`Email Message`](#email-message) | Id ile eşleşir |

## Email Inbox

Alınan e-postalar

> Tablo numarası 8886. SQL adı: `[ŞİRKET ADI$Email Inbox$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Kayıt numarası | 1 |
| `Message Id` | Guid |  | İletinin kimliği | 2 |
| `Account Id` | Guid |  | E-posta hesabının kimliği | 3 |
| `Connector` | Enum |  | Bağlayıcı | 4 |
| `User Security Id` | Guid |  | Kullanıcının güvenlik numarası (GUID) | 5 |
| `Description` | Text | 2048 | Açıklama | 6 |
| `Conversation Id` | Text | 2048 | Yazışma kimliği | 7 |
| `External Message Id` | Text | 2048 | Dış ileti kimliği | 8 |
| `Sender Name` | Text | 250 | Gönderenin adı | 9 |
| `Sender Address` | Text | 250 | Gönderenin adresi | 10 |
| `Received DateTime` | DateTime |  | Alınma zamanı | 11 |
| `Sent DateTime` | DateTime |  | Gönderilme zamanı | 12 |
| `Is Read` | Boolean |  | Okundu | 13 |
| `Is Draft` | Boolean |  | Taslak | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Message Id` | [`Email Message`](#email-message) | Id ile eşleşir |

## Email Rate Limit

E-posta hesabının gönderim sınırları

> Tablo numarası 8912. SQL adı: `[ŞİRKET ADI$Email Rate Limit$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Account Id`, `Connector`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Account Id` | Guid |  | E-posta hesabının kimliği | 1 |
| `Email Address` | Text | 2048 | E-posta adresi | 2 |
| `Rate Limit` | Integer |  | Dakikadaki gönderim sınırı | 3 |
| `Connector` | Enum |  | Bağlayıcı | 4 |
| `Concurrency Limit` | Integer |  | Eşzamanlı gönderim sınırı | 5 |
| `Max. Retry Limit` | Integer |  | En çok yeniden deneme | 6 |

## Email View Policy

Kullanıcının hangi e-postaları görebileceği

> Tablo numarası 8930. SQL adı: `[ŞİRKET ADI$Email View Policy$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `User Security ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User Security ID` | Guid |  | Kullanıcının güvenlik numarası (GUID) | 1 |
| `User ID` | Code | 50 | Kullanıcı | 2 |
| `Email View Policy` | Enum |  | Görüntüleme kuralı (0 Kendi e-postaları, 1 Bütün e-postalar, 2 İlişkili kayıtların hepsine erişimi varsa, 3 İlişkili kayıtlardan birine erişimi varsa) | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Email Scenario Attachments

E-posta senaryosunun varsayılan ekleri

> Tablo numarası 8911. SQL adı: `[ŞİRKET ADI$Email Scenario Attachments$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | BigInteger |  | Kayıt numarası | 1 |
| `Scenario` | Enum |  | Senaryo | 2 |
| `Attachment Name` | Text | 250 | Ek adı | 3 |
| `Email Attachment` | Media |  | E-posta eki | 4 |
| `AttachmentDefaultStatus` | Boolean |  | Ek varsayılan olarak gelsin | 5 |

## User Task Group Member

Görev grubunun üyeleri

> Tablo numarası 1176. SQL adı: Business Central'da `[ŞİRKET ADI$User Task Group Member$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$User Task Group Member]`.

**Birincil anahtar:** `User Task Group Code`, `User Security ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User Task Group Code` | Code | 20 | Görev grubu kodu | 1 |
| `User Security ID` | Guid |  | Kullanıcının güvenlik numarası (GUID) | 2 |
| `User Name` | Code | 50 | Kullanıcı adı; FlowField, SQL'de yok, kaynağı User | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User Task Group Code` | [`User Task Group`](#user-task-group) | Code ile eşleşir |
| `User Security ID` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |

## User Login

Kullanıcıların ilk ve son oturum tarihleri

> Tablo numarası 9008. SQL adı: `[ŞİRKET ADI$User Login$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `User SID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User SID` | Guid |  | Kullanıcının güvenlik numarası (GUID) | 1 |
| `First Login Date` | Date |  | İlk oturum tarihi | 2 |
| `Penultimate Login Date` | DateTime |  | Sondan bir önceki oturum tarihi | 3 |
| `Last Login Date` | DateTime |  | Son oturum tarihi | 4 |

## User Plan

Kullanıcıların lisans planları

> Tablo numarası 9005. SQL adı: `[User Plan$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Plan ID`, `User Security ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User Security ID` | Guid |  | Kullanıcının güvenlik numarası (GUID) | 1 |
| `Plan ID` | Guid |  | Lisans planı kimliği | 2 |
| `User Name` | Code | 50 | Kullanıcı adı; FlowField, SQL'de yok, kaynağı User | 10 |
| `User Full Name` | Text | 80 | Kullanıcının tam adı; FlowField, SQL'de yok, kaynağı User | 11 |
| `Plan Name` | Text | 50 | Lisans planı adı; FlowField, SQL'de yok, kaynağı Plan | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User Security ID` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `Plan ID` | [`Plan`](#plan) | Plan ID ile eşleşir |

## Plan

Lisans planları

> Tablo numarası 9004. SQL adı: `[Plan$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Plan ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Plan ID` | Guid |  | Lisans planı kimliği | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Role Center ID` | Integer |  | Varsayılan rol merkezi numarası | 3 |

## Default Permission Set In Plan

Lisans planının varsayılan yetki kümeleri

> Tablo numarası 9019. SQL adı: `[Default Permission Set In Plan$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Plan ID`, `Role ID`, `Scope`, `App ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Plan ID` | Guid |  | Lisans planı kimliği | 2 |
| `Role ID` | Code | 20 | Yetki kümesi kodu | 3 |
| `Role Name` | Text | 30 | Yetki kümesi adı; FlowField, SQL'de yok, kaynağı Aggregate Permission Set | 4 |
| `App ID` | Guid |  | Uzantı kimliği | 5 |
| `App Name` | Text | 250 | Uzantı adı; FlowField, SQL'de yok, kaynağı Published Application | 6 |
| `Scope` | Option |  | Yetki kümesinin kapsamı (0 Sistem, 1 Kiracı) | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Plan ID` | [`Plan`](#plan) | Plan ID ile eşleşir |

## Custom Permission Set In Plan

Lisans planına şirketin eklediği yetki kümeleri

> Tablo numarası 9018. SQL adı: `[Custom Permission Set In Plan$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Integer |  | Kayıt numarası | 1 |
| `Plan ID` | Guid |  | Lisans planı kimliği | 2 |
| `Role ID` | Code | 20 | Yetki kümesi kodu | 3 |
| `Role Name` | Text | 30 | Yetki kümesi adı; FlowField, SQL'de yok, kaynağı Aggregate Permission Set | 4 |
| `App ID` | Guid |  | Uzantı kimliği | 5 |
| `App Name` | Text | 250 | Uzantı adı; FlowField, SQL'de yok, kaynağı Published Application | 6 |
| `Scope` | Option |  | Yetki kümesinin kapsamı (0 Sistem, 1 Kiracı) | 7 |
| `Company Name` | Text | 30 | Şirket adı | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Plan ID` | [`Plan`](#plan) | Plan ID ile eşleşir |
| `Company Name` | [`Company`](30-platform.md#company) | Name ile eşleşir |

## Security Group

Yetki verilen Microsoft Entra veya Windows grupları

> Tablo numarası 9020. SQL adı: `[Security Group$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Group User SID` | Guid |  | Grubu temsil eden kullanıcının GUID değeri | 2 |
| `AAD Group ID` | Text | 80 | Microsoft Entra grup kimliği; FlowField, SQL'de yok, kaynağı User Property | 3 |
| `Windows Group ID` | Text | 119 | Windows grup kimliği; FlowField, SQL'de yok, kaynağı User | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Group User SID` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |

## Experience Tier Setup

Şirketin deneyim düzeyi (Essentials, Premium)

> Tablo numarası 9176. SQL adı: Business Central'da `[Experience Tier Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[Experience Tier Setup]`.

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Company Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Company Name` | Text | 30 | Şirket adı | 1 |
| `Basic` | Boolean |  | Temel deneyim | 100 |
| `Essential` | Boolean |  | Essentials deneyimi | 200 |
| `Premium` | Boolean |  | Premium deneyimi | 225 |
| `Preview` | Boolean |  | Önizleme özellikleri açık | 250 |
| `Advanced` | Boolean |  | Gelişmiş deneyim | 300 |
| `Custom` | Boolean |  | Özel deneyim | 400 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Company Name` | [`Company`](30-platform.md#company) | Name ile eşleşir |

## Cue Setup

Rol merkezi göstergelerinin renk eşikleri

> Tablo numarası 9701. SQL adı: `[ŞİRKET ADI$Cue Setup$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `User Name`, `Table ID`, `Field No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User Name` | Code | 50 | Kullanıcı adı | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Field No.` | Integer |  | Alan numarası | 3 |
| `Field Name` | Text | 80 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 4 |
| `Low Range Style` | Enum |  | Alt aralığın rengi (0 Yok, 7 Olumlu, 8 Olumsuz, 9 Belirsiz, 10 Önemsiz) | 5 |
| `Threshold 1` | Decimal |  | 1. eşik | 6 |
| `Middle Range Style` | Enum |  | Orta aralığın rengi (0 Yok, 7 Olumlu, 8 Olumsuz, 9 Belirsiz, 10 Önemsiz) | 7 |
| `Threshold 2` | Decimal |  | 2. eşik | 8 |
| `High Range Style` | Enum |  | Üst aralığın rengi (0 Yok, 7 Olumlu, 8 Olumsuz, 9 Belirsiz, 10 Önemsiz) | 9 |
| `Table Name` | Text | 249 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 10 |
| `Personalized` | Boolean |  | Kişiselleştirildi | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User Name` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Word Template

Word şablonları

> Tablo numarası 9988. SQL adı: `[ŞİRKET ADI$Word Template$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 30 | Kod | 1 |
| `Name` | Text | 250 | Ad | 2 |
| `Table ID` | Integer |  | Tablo numarası | 3 |
| `Template` | Media |  | Şablon | 4 |
| `Table Caption` | Text | 80 | Tablo adı; FlowField, SQL'de yok, kaynağı Table Metadata | 5 |
| `Language Code` | Code | 10 | Dil kodu | 6 |
| `Language Name` | Text | 80 | Dil adı; FlowField, SQL'de yok, kaynağı Language | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Word Template Field

Word şablonunun alanları

> Tablo numarası 9989. SQL adı: `[ŞİRKET ADI$Word Template Field$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Word Template Code`, `Table ID`, `Field Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Word Template Code` | Code | 30 | Word şablonu kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Field Name` | Text | 30 | Alan adı | 3 |
| `Field No.` | Integer |  | Alan numarası | 4 |
| `Exclude` | Boolean |  | Birleştirme dışında bırak | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Word Template Code` | [`Word Template`](#word-template) | Code ile eşleşir |

## Word Templates Table

Word şablonu oluşturulabilen tablolar

> Tablo numarası 9987. SQL adı: `[ŞİRKET ADI$Word Templates Table$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Table Caption` | Text | 80 | Tablo adı; FlowField, SQL'de yok, kaynağı Table Metadata | 2 |

## Word Templates Related Table

Word şablonunun ilişkili tabloları

> Tablo numarası 9990. SQL adı: `[ŞİRKET ADI$Word Templates Related Table$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Code`, `Related Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 30 | Kod | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Related Table ID` | Integer |  | İlişkili tablo numarası | 3 |
| `Related Table Caption` | Text | 249 | İlişkili tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 4 |
| `Field No.` | Integer |  | Alan numarası | 5 |
| `Field Caption` | Text | 80 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 6 |
| `Related Table Code` | Code | 5 | İlişkili tablonun ön eki | 7 |
| `Source Record ID` | Guid |  | Kaynak kaydın SystemId değeri | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Word Template`](#word-template) | Code ile eşleşir |

## Excel Template Storage

Mali tabloların Excel şablon dosyaları

> Tablo numarası 880. SQL adı: Business Central'da `[ŞİRKET ADI$Excel Template Storage$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Excel Template Storage]`.

**Birincil anahtar:** `TemplateName`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `TemplateName` | Text | 250 | Şablon adı | 1 |
| `TemplateFile` | Blob |  | Şablon dosyası | 2 |
| `TemplateFileName` | Text | 250 | Şablon dosyasının adı | 3 |

## Translation

Kayıtlardaki metin alanlarının çevirileri

> Tablo numarası 3712. SQL adı: `[ŞİRKET ADI$Translation$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Language ID`, `System ID`, `Field ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Language ID` | Integer |  | Dil numarası (Windows LCID; Türkçe 1055) | 1 |
| `System ID` | Guid |  | İlgili kaydın SystemId değeri | 2 |
| `Table ID` | Integer |  | Tablo numarası | 3 |
| `Field ID` | Integer |  | Alan numarası | 4 |
| `Value` | Text | 2048 | Değer | 5 |
| `Language Name` | Text | 50 | Dil adı; FlowField, SQL'de yok, kaynağı Language | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Language ID` | [`Language`](20-genel.md#language) | Windows Language ID ile eşleşir |

## Object Translation

Rapor gibi nesnelerin ad çevirileri

> Tablo numarası 377. SQL adı: Business Central'da `[Object Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[Object Translation]`.

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Object Type`, `Object ID`, `Language ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Object Type` | Option |  | Açılacak nesne türü (0 boş, 1 Tablo, 2 Form, 3 Rapor, 4 boş, 5 Codeunit, 6 XMLport, 7 MenuSuite, 8 Sayfa) | 1 |
| `Object ID` | Integer |  | Açılacak nesne numarası | 2 |
| `Language ID` | Integer |  | Dil numarası (Windows LCID; Türkçe 1055) | 3 |
| `Language Name` | Text | 80 | Dil adı; FlowField, SQL'de yok, kaynağı Windows Language | 4 |
| `Description` | Text | 250 | Açıklama | 5 |
| `Object Name` | Text | 30 | Nesne adı; FlowField, SQL'de yok, kaynağı AllObj | 6 |

## Recurrence Schedule

Yineleme zamanlamaları

> Tablo numarası 4690. SQL adı: `[ŞİRKET ADI$Recurrence Schedule$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Kimlik numarası | 1 |
| `Pattern` | Enum |  | Yineleme düzeni (0 Günlük, 1 Haftalık, 2 Aylık, 3 Yıllık) | 2 |
| `Recurs Every` | Integer |  | Kaç birimde bir yinelenir | 3 |
| `Monthly Pattern` | Enum |  | Aylık düzen (0 Belirli gün, 1 Haftanın gününe göre) | 4 |
| `Recurs on Day` | Integer |  | Ayın hangi günü | 5 |
| `Ordinal Recurrence No.` | Enum |  | Ayın kaçıncı haftası (0 İlk, 1 İkinci, 2 Üçüncü, 3 Dördüncü, 4 Son) | 6 |
| `Start Time` | Time |  | Başlangıç saati | 8 |
| `Recurs on Monday` | Boolean |  | Pazartesi yinelenir | 9 |
| `Recurs on Tuesday` | Boolean |  | Salı yinelenir | 10 |
| `Recurs on Wednesday` | Boolean |  | Çarşamba yinelenir | 11 |
| `Recurs on Thursday` | Boolean |  | Perşembe yinelenir | 12 |
| `Recurs on Friday` | Boolean |  | Cuma yinelenir | 13 |
| `Recurs on Saturday` | Boolean |  | Cumartesi yinelenir | 14 |
| `Recurs on Sunday` | Boolean |  | Pazar yinelenir | 15 |
| `Weekday` | Enum |  | Haftanın günü (1 Pazartesi, 2 Salı, 3 Çarşamba, 4 Perşembe, 5 Cuma, 6 Cumartesi, 7 Pazar, 8 Gün, 9 Haftanın günü, 10 Hafta sonu günü) | 16 |
| `Month` | Enum |  | Ay (1 Ocak, 2 Şubat, 3 Mart, 4 Nisan, 5 Mayıs, 6 Haziran, 7 Temmuz, 8 Ağustos, 9 Eylül, 10 Ekim, 11 Kasım, 12 Aralık) | 17 |
| `Start Date` | Date |  | Başlangıç tarihi | 21 |
| `End Date` | Date |  | Bitiş tarihi | 22 |

## Retention Policy Log Entry

Veri saklama işinin günlüğü

> Tablo numarası 3905. SQL adı: `[ŞİRKET ADI$Retention Policy Log Entry$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | BigInteger |  | Kayıt numarası | 1 |
| `Session Id` | Integer |  | Oturum numarası | 3 |
| `User Id` | Code | 50 | Kullanıcı; FlowField, SQL'de yok, kaynağı User | 4 |
| `Category` | Enum |  | Günlük kategorisi (0 İzinli tablolar, 1 Süre, 2 Kurulum, 3 Uygulama, 10 Zamanlama) | 5 |
| `Message Type` | Enum |  | İleti türü (0 Hata, 1 Uyarı, 2 Bilgi) | 6 |
| `Message` | Text | 2048 | İleti | 7 |

## Retention Policy Allowed Table

Veri saklama kuralı tanımlanabilen tablolar

> Tablo numarası 3903. SQL adı: `[ŞİRKET ADI$Retention Policy Allowed Table$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Table Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Id` | Integer |  | Tablo numarası | 1 |
| `Default Date Field No.` | Integer |  | Varsayılan tarih alanı numarası | 2 |
| `Mandatory Min. Reten. Days` | Integer |  | En az saklama süresi (gün) | 10 |
| `Reten. Pol. Filtering ` | Enum |  | Süzme yöntemi (0 Varsayılan, 3999 Belge arşivi süzmesi) | 20 |
| `Reten. Pol. Deleting` | Enum |  | Silme yöntemi | 30 |
| `Truncate Allowed` | Boolean |  | Tablonun tek seferde boşaltılmasına izin | 40 |
| `Table Filters` | Blob |  | Tablo süzgeçleri | 100 |

## Table Information Cache

Tabloların kayıt sayısı ve boyutu

> Tablo numarası 8700. SQL adı: `[Table Information Cache$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Company Name`, `Table No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Company Name` | Text | 30 | Şirket adı | 1 |
| `Table No.` | Integer |  | Tablo numarası | 2 |
| `Table Name` | Text | 30 | Tablo adı | 3 |
| `No. of Records` | Integer |  | Kayıt sayısı | 4 |
| `Record Size` | Decimal |  | Ortalama kayıt boyutu (bayt) | 5 |
| `Size (KB)` | Integer |  | Toplam boyut (KB) | 6 |
| `Compression` | Option |  | Sıkıştırma türü (0 boş, 1 Satır, 2 Sayfa, 3 Sütun deposu, 4 Arşiv sütun deposu) | 7 |
| `Data Size (KB)` | Integer |  | Veri boyutu (KB) | 8 |
| `Index Size (KB)` | Integer |  | İndeks boyutu (KB) | 9 |
| `Last Period Data Size (KB)` | Integer |  | Önceki dönemin veri boyutu (KB) | 8700 |
| `Growth %` | Decimal |  | Büyüme (%) | 8702 |
| `Last Period No. of Records` | Integer |  | Önceki dönemin kayıt sayısı | 8701 |

## Upgrade Tags

Sürüm güncellemesinde çalışan veri dönüşümleri

> Tablo numarası 9999. SQL adı: `[Upgrade Tags$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

> Şirketten bağımsızdır, bütün şirketler aynı tabloyu kullanır; SQL adında şirket adı yoktur.

**Birincil anahtar:** `Tag`, `Company`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Tag` | Code | 250 | Güncelleme etiketi | 1 |
| `Tag Timestamp` | DateTime |  | Etiketin zamanı | 2 |
| `Company` | Code | 30 | Şirket | 3 |
| `Skipped Upgrade` | Boolean |  | Güncelleme atlandı | 4 |

## OAuth 2.0 Setup

OAuth 2.0 bağlantı ayarları

> Tablo numarası 1140. SQL adı: Business Central'da `[ŞİRKET ADI$OAuth 2_0 Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$OAuth 2_0 Setup]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Service URL` | Text | 250 | Hizmet adresi | 3 |
| `Redirect URL` | Text | 250 | Yönlendirme adresi | 4 |
| `Client ID` | Guid |  | İstemci kimliğinin saklama anahtarı | 5 |
| `Client Secret` | Guid |  | İstemci gizli bilgisinin saklama anahtarı | 6 |
| `Access Token` | Guid |  | Erişim belirtecinin saklama anahtarı | 7 |
| `Refresh Token` | Guid |  | Yenileme belirtecinin saklama anahtarı | 8 |
| `Authorization URL Path` | Text | 250 | Yetkilendirme adresinin yolu | 9 |
| `Access Token URL Path` | Text | 250 | Erişim belirteci adresinin yolu | 10 |
| `Refresh Token URL Path` | Text | 250 | Yenileme belirteci adresinin yolu | 11 |
| `Scope` | Text | 250 | İstenen erişim kapsamı | 12 |
| `Authorization Response Type` | Text | 250 | Yetkilendirme yanıt türü | 13 |
| `Status` | Option |  | Durum (0 boş, 1 Açık, 2 Kapalı, 3 Bağlı, 4 Hata) | 14 |
| `Token DataScope` | Option |  | Belirtecin kapsamı (0 Uygulama, 1 Kullanıcı, 2 Şirket, 3 Kullanıcı ve şirket) | 15 |
| `Activity Log ID` | Integer |  | İşlem günlüğü numarası | 16 |
| `Daily Limit` | Integer |  | Günlük istek sınırı | 17 |
| `Daily Count` | Integer |  | Günlük istek sayısı | 18 |
| `Latest Datetime` | DateTime |  | Son istek zamanı | 19 |
| `Access Token Due DateTime` | DateTime |  | Erişim belirtecinin bitiş zamanı | 20 |
| `Feature GUID` | Guid |  | Özelliğin GUID değeri | 21 |
| `User ID` | Code | 50 | Kullanıcı | 22 |
| `Code Challenge Method` | Enum |  | Kod sınama yöntemi (0 boş, 1 S256) | 50 |
| `Code Verifier` | Guid |  | Kod doğrulayıcının saklama kimliği | 51 |
| `Use Nonce` | Boolean |  | Tek kullanımlık değer (nonce) kullan | 52 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Data Privacy Records

Gizlilik isteği için derlenen kişisel veriler

> Tablo numarası 1181. SQL adı: Business Central'da `[ŞİRKET ADI$Data Privacy Records$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Data Privacy Records]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Kimlik numarası | 1 |
| `Table No.` | Integer |  | Tablo numarası | 2 |
| `Table Name` | Text | 30 | Tablo adı; FlowField, SQL'de yok, kaynağı Field | 3 |
| `Field No.` | Integer |  | Alan numarası | 4 |
| `Field Name` | Text | 30 | Alan adı; FlowField, SQL'de yok, kaynağı Field | 5 |
| `Field DataType` | Text | 20 | Alanın veri tipi | 6 |
| `Field Value` | Text | 250 | Alanın değeri | 7 |

## Persistent Blob

Kalıcı dosya içerikleri

> Tablo numarası 4151. SQL adı: `[ŞİRKET ADI$Persistent Blob$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | BigInteger |  | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Blob` | Blob |  | İçerik | 2 |

## File Scenario

Dosya senaryosuna göre kullanılan depolama hesabı

> Tablo numarası 9454. SQL adı: `[ŞİRKET ADI$File Scenario$63ca2fa4-4f03-4f2b-a480-172fef340d3f]` (System Application uygulaması).

**Birincil anahtar:** `Scenario`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Scenario` | Enum |  | Senaryo | 1 |
| `Connector` | Enum |  | Bağlayıcı | 2 |
| `Account Id` | Guid |  | Dosya hesabının kimliği | 3 |
