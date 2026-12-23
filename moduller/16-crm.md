# CRM ve İlişki Yönetimi Modülü

[← Ana sayfa](../README.md) · 57 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Contact`](#contact) | İlgili kişi ve şirket kartı (CRM) | 86 |
| [`Contact Business Relation`](#contact-business-relation) | İlgili kişinin müşteri, satıcı, banka veya çalışanla bağı | 6 |
| [`Business Relation`](#business-relation) | İş ilişkisi türleri | 3 |
| [`Contact Alt. Address`](#contact-alt-address) | İlgili kişilerin alternatif adresleri | 21 |
| [`Contact Industry Group`](#contact-industry-group) | İlgili kişilerin sektör grupları | 4 |
| [`Industry Group`](#industry-group) | Sektör grubu tanımları | 3 |
| [`Contact Job Responsibility`](#contact-job-responsibility) | İlgili kişilerin görev sorumlulukları | 5 |
| [`Job Responsibility`](#job-responsibility) | Görev sorumluluğu tanımları | 3 |
| [`Contact Mailing Group`](#contact-mailing-group) | İlgili kişilerin posta grupları | 5 |
| [`Mailing Group`](#mailing-group) | Posta grubu tanımları | 3 |
| [`Contact Web Source`](#contact-web-source) | İlgili kişiler için web kaynakları | 5 |
| [`Web Source`](#web-source) | Web kaynağı tanımları | 4 |
| [`Contact Profile Answer`](#contact-profile-answer) | İlgili kişilerin profil yanıtları | 12 |
| [`Profile Questionnaire Header`](#profile-questionnaire-header) | Profil anketi başlıkları | 5 |
| [`Profile Questionnaire Line`](#profile-questionnaire-line) | Profil anketi soru ve yanıtları | 26 |
| [`Organizational Level`](#organizational-level) | Kurumsal düzeyler | 2 |
| [`Salutation`](#salutation) | Hitaplar | 2 |
| [`Salutation Formula`](#salutation-formula) | Hitap kalıpları | 10 |
| [`Interaction Log Entry`](#interaction-log-entry) | Etkileşim kayıtları (arama, e-posta, toplantı) | 45 |
| [`Interaction Template`](#interaction-template) | Etkileşim şablonları | 20 |
| [`Interaction Group`](#interaction-group) | Etkileşim grupları | 6 |
| [`Attachment`](#attachment) | CRM ekleri | 13 |
| [`Campaign`](#campaign) | Kampanyalar | 38 |
| [`Campaign Entry`](#campaign-entry) | Kampanya hareketleri | 13 |
| [`Campaign Status`](#campaign-status) | Kampanya durumları | 2 |
| [`Campaign Target Group`](#campaign-target-group) | Kampanyanın hedef grubu | 3 |
| [`Opportunity`](#opportunity) | Satış fırsatları | 38 |
| [`Opportunity Entry`](#opportunity-entry) | Fırsatların aşama geçmişi | 25 |
| [`Sales Cycle`](#sales-cycle) | Satış döngüleri | 9 |
| [`Sales Cycle Stage`](#sales-cycle-stage) | Satış döngüsünün aşamaları | 15 |
| [`Close Opportunity Code`](#close-opportunity-code) | Fırsat kapatma nedenleri | 4 |
| [`Segment Header`](#segment-header) | Segment başlıkları | 27 |
| [`Segment Line`](#segment-line) | Segmentteki ilgili kişiler | 47 |
| [`To-do`](#to-do) | Görevler | 56 |
| [`Attendee`](#attendee) | Toplantı katılımcıları | 9 |
| [`Activity`](#activity) | Aktivite tanımları | 2 |
| [`Activity Step`](#activity-step) | Aktivite adımları | 6 |
| [`Team`](#team) | Satış ekipleri | 12 |
| [`Team Salesperson`](#team-salesperson) | Ekiplerin temsilcileri | 4 |
| [`Salesperson/Purchaser`](#salespersonpurchaser) | Satış ve satınalma temsilcileri | 42 |
| [`Rlshp. Mgt. Comment Line`](#rlshp-mgt-comment-line) | CRM yorumları | 8 |
| [`Marketing Setup`](#marketing-setup) | Pazarlama kurulumu (tek satır) | 36 |
| [`Contact Alt. Addr. Date Range`](#contact-alt-addr-date-range) | İlgili kişinin alternatif adresinin geçerlilik tarihleri | 4 |
| [`Contact Duplicate`](#contact-duplicate) | Yinelenme olasılığı bulunan ilgili kişiler | 6 |
| [`Cont. Duplicate Search String`](#cont-duplicate-search-string) | Yinelenen kişi aramasında kullanılan metinler | 4 |
| [`Duplicate Search String Setup`](#duplicate-search-string-setup) | Yinelenen kişi aramasında kullanılacak alanlar | 4 |
| [`Rating`](#rating) | Profil puanlamasında yanıtların puanları | 6 |
| [`Inter. Log Entry Comment Line`](#inter-log-entry-comment-line) | Etkileşim kayıtlarının yorumları | 6 |
| [`Interaction Tmpl. Language`](#interaction-tmpl-language) | Etkileşim şablonunun dile göre ekleri | 9 |
| [`Interaction Template Setup`](#interaction-template-setup) | Belge türüne göre etkileşim şablonları (tek satır) | 31 |
| [`Segment Criteria Line`](#segment-criteria-line) | Segmenti oluşturan ölçütler | 13 |
| [`Saved Segment Criteria`](#saved-segment-criteria) | Kaydedilmiş segment ölçütleri | 4 |
| [`Saved Segment Criteria Line`](#saved-segment-criteria-line) | Kaydedilmiş segment ölçütünün satırları | 13 |
| [`Segment Interaction Language`](#segment-interaction-language) | Segment etkileşiminin dile göre ekleri | 7 |
| [`Segment History`](#segment-history) | Segmente ekleme ve çıkarma geçmişi | 5 |
| [`Logged Segment`](#logged-segment) | Etkileşim olarak kaydedilen segmentler | 8 |
| [`To-do Interaction Language`](#to-do-interaction-language) | Görevin dile göre ekleri | 4 |

## Contact

İlgili kişi ve şirket kartı (CRM)

> Tablo numarası 5050. SQL adı: Business Central'da `[ŞİRKET ADI$Contact$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Search Name` | Code | 100 | Arama adı | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Phone No.` | Text | 30 | Telefon | 9 |
| `Telex No.` | Text | 20 | Teleks | 10 |
| `Territory Code` | Code | 10 | Satış bölgesi kodu | 15 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 22 |
| `Language Code` | Code | 10 | Dil kodu | 24 |
| `Registration Number` | Text | 50 | Sicil numarası | 25 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 29 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Rlshp. Mgt. Comment Line | 38 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 48 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 54 |
| `Fax No.` | Text | 30 | Faks | 84 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 85 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 86 |
| `Post Code` | Code | 20 | Posta kodu | 91 |
| `County` | Text | 30 | Bölge/eyalet | 92 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Image` | Media |  | Resim (medya) | 140 |
| `Privacy Blocked` | Boolean |  | Gizlilik nedeniyle bloke | 150 |
| `Minor` | Boolean |  | Reşit değil | 151 |
| `Parental Consent Received` | Boolean |  | Veli onayı alındı | 152 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Type` | Enum |  | Tür (0 Şirket, 1 Kişi) | 5050 |
| `Company No.` | Code | 20 | Bağlı şirketin ilgili kişi numarası | 5051 |
| `Company Name` | Text | 100 | Şirket adı | 5052 |
| `Lookup Contact No.` | Code | 20 | Aramada kullanılan ilgili kişi numarası | 5053 |
| `First Name` | Text | 30 | Ad | 5054 |
| `Middle Name` | Text | 30 | İkinci ad | 5055 |
| `Surname` | Text | 30 | Soyadı | 5056 |
| `Job Title` | Text | 30 | Görev unvanı | 5058 |
| `Initials` | Text | 30 | Baş harfler | 5059 |
| `Extension No.` | Text | 30 | Dahili telefon | 5060 |
| `Mobile Phone No.` | Text | 30 | Cep telefonu | 5061 |
| `Pager` | Text | 30 | Çağrı cihazı | 5062 |
| `Organizational Level Code` | Code | 10 | Kurumsal düzey kodu | 5063 |
| `Exclude from Segment` | Boolean |  | Segmentlere alınmasın | 5064 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5065 |
| `Next Task Date` | Date |  | Sonraki görev tarihi; FlowField, SQL'de yok, kaynağı To-do | 5066 |
| `Last Date Attempted` | Date |  | Son ulaşma denemesi tarihi; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 5067 |
| `Date of Last Interaction` | Date |  | Son etkileşim tarihi; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 5068 |
| `No. of Job Responsibilities` | Integer |  | Görev sorumluluğu sayısı; FlowField, SQL'de yok, kaynağı Contact Job Responsibility | 5069 |
| `No. of Industry Groups` | Integer |  | Sektör grubu sayısı; FlowField, SQL'de yok, kaynağı Contact Industry Group | 5070 |
| `No. of Business Relations` | Integer |  | İş ilişkisi sayısı; FlowField, SQL'de yok, kaynağı Contact Business Relation | 5071 |
| `No. of Mailing Groups` | Integer |  | Posta grubu sayısı; FlowField, SQL'de yok, kaynağı Contact Mailing Group | 5072 |
| `External ID` | Code | 20 | Dış numara | 5073 |
| `No. of Interactions` | Integer |  | Etkileşim sayısı; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 5074 |
| `Cost (LCY)` | Decimal |  | Maliyet, yerel para biriminde; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 5076 |
| `Duration (Min.)` | Decimal |  | Süre (dakika); FlowField, SQL'de yok, kaynağı Interaction Log Entry | 5077 |
| `No. of Opportunities` | Integer |  | Fırsat sayısı; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5078 |
| `Estimated Value (LCY)` | Decimal |  | Tahmini değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5079 |
| `Calcd. Current Value (LCY)` | Decimal |  | Hesaplanan güncel değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5080 |
| `Opportunity Entry Exists` | Boolean |  | Fırsat kaydı var; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5082 |
| `Task Entry Exists` | Boolean |  | Görev kaydı var; FlowField, SQL'de yok, kaynağı To-do | 5083 |
| `Salesperson Filter` | Code | 20 | Satış temsilcisi süzgeci; FlowFilter, SQL'de yok | 5084 |
| `Campaign Filter` | Code | 20 | Kampanya süzgeci; FlowFilter, SQL'de yok | 5085 |
| `Contact Business Relation` | Enum |  | İş ilişkisi (0 boş, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Çalışan, 100 Yok, 101 Diğer, 102 Birden çok) | 5086 |
| `Action Taken Filter` | Enum |  | Yapılan işlem süzgeci (0 boş, 1 Sonraki, 2 Önceki, 3 Güncellendi, 4 Atlandı, 5 Kazanıldı, 6 Kaybedildi); FlowFilter, SQL'de yok | 5087 |
| `Sales Cycle Filter` | Code | 10 | Satış döngüsü süzgeci; FlowFilter, SQL'de yok | 5088 |
| `Sales Cycle Stage Filter` | Integer |  | Satış döngüsü aşaması süzgeci; FlowFilter, SQL'de yok | 5089 |
| `Probability % Filter` | Decimal |  | Olasılık (%) süzgeci; FlowFilter, SQL'de yok | 5090 |
| `Completed % Filter` | Decimal |  | Tamamlanma (%) süzgeci; FlowFilter, SQL'de yok | 5091 |
| `Estimated Value Filter` | Decimal |  | Tahmini değer süzgeci; FlowFilter, SQL'de yok | 5092 |
| `Calcd. Current Value Filter` | Decimal |  | Hesaplanan güncel değer süzgeci; FlowFilter, SQL'de yok | 5093 |
| `Chances of Success % Filter` | Decimal |  | Başarı olasılığı (%) süzgeci; FlowFilter, SQL'de yok | 5094 |
| `Task Status Filter` | Enum |  | Görev durumu süzgeci (0 Başlamadı, 1 Sürüyor, 2 Tamamlandı, 3 Bekliyor, 4 Ertelendi); FlowFilter, SQL'de yok | 5095 |
| `Task Closed Filter` | Boolean |  | Görev kapandı süzgeci; FlowFilter, SQL'de yok | 5096 |
| `Priority Filter` | Option |  | Öncelik süzgeci (0 Düşük, 1 Normal, 2 Yüksek); FlowFilter, SQL'de yok | 5097 |
| `Team Filter` | Code | 10 | Ekip süzgeci; FlowFilter, SQL'de yok | 5098 |
| `Close Opportunity Filter` | Code | 10 | Fırsat kapatma kodu süzgeci; FlowFilter, SQL'de yok | 5099 |
| `Correspondence Type` | Enum |  | Yazışma türü (0 boş, 1 Kâğıt, 2 E-posta) | 5100 |
| `Salutation Code` | Code | 10 | Hitap kodu | 5101 |
| `Search E-Mail` | Code | 80 | Aramada kullanılan e-posta | 5102 |
| `Last Time Modified` | Time |  | Son değişiklik saati | 5104 |
| `E-Mail 2` | Text | 80 | İkinci e-posta | 5105 |
| `Job Responsibility Filter` | Code | 10 | Görev sorumluluğu süzgeci; FlowFilter, SQL'de yok | 5106 |
| `Xrm Id` | Guid |  | Dataverse (CRM) kaydının GUID değeri | 8050 |
| `Cust. Subscription Contracts` | Integer |  | Müşteri abonelik sözleşmesi sayısı; FlowField, SQL'de yok, kaynağı Customer Subscription Contract; Subscription Billing eklentisi | 8000 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Company No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Company Name` | [`Contact`](#contact) | Name ile eşleşir |
| `Lookup Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Organizational Level Code` | [`Organizational Level`](#organizational-level) | Code ile eşleşir |
| `Salutation Code` | [`Salutation`](#salutation) | Code ile eşleşir |

## Contact Business Relation

İlgili kişinin müşteri, satıcı, banka veya çalışanla bağı

> Tablo numarası 5054. SQL adı: Business Central'da `[ŞİRKET ADI$Contact Business Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact Business Relation]`.

> Müşteri ile ilgili kişi arasındaki bağ buradan kurulur: `Link to Table` = 1 ve `No.` = müşteri numarası.

**Birincil anahtar:** `Contact No.`, `Business Relation Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Business Relation Code` | Code | 10 | İş ilişkisi kodu | 2 |
| `Link to Table` | Enum |  | Bağlandığı tablo (0 boş, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Çalışan) | 3 |
| `No.` | Code | 20 | Numara | 4 |
| `Business Relation Description` | Text | 100 | İş ilişkisi açıklaması; FlowField, SQL'de yok, kaynağı Business Relation | 5 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Business Relation Code` | [`Business Relation`](#business-relation) | Code ile eşleşir |
| `No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Link to Table = Customer iken |
| `No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Link to Table = Vendor iken |
| `No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Link to Table = Bank Account iken |
| `No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Link to Table = Employee iken |

## Business Relation

İş ilişkisi türleri

> Tablo numarası 5053. SQL adı: Business Central'da `[ŞİRKET ADI$Business Relation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Business Relation]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `No. of Contacts` | Integer |  | İlgili kişi sayısı; FlowField, SQL'de yok, kaynağı Contact Business Relation | 3 |

## Contact Alt. Address

İlgili kişilerin alternatif adresleri

> Tablo numarası 5051. SQL adı: Business Central'da `[ŞİRKET ADI$Contact Alt_ Address$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact Alt_ Address]`.

**Birincil anahtar:** `Contact No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Company Name` | Text | 100 | Şirket adı | 3 |
| `Company Name 2` | Text | 50 | Şirket adının devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Post Code` | Code | 20 | Posta kodu | 8 |
| `County` | Text | 30 | Bölge/eyalet | 9 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 10 |
| `Phone No.` | Text | 30 | Telefon | 12 |
| `Telex No.` | Text | 20 | Teleks | 13 |
| `Extension No.` | Text | 30 | Dahili telefon | 14 |
| `Mobile Phone No.` | Text | 30 | Cep telefonu | 15 |
| `Pager` | Text | 30 | Çağrı cihazı | 16 |
| `E-Mail` | Text | 80 | E-posta | 17 |
| `Home Page` | Text | 255 | Web sitesi | 18 |
| `Fax No.` | Text | 30 | Faks | 19 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 20 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 21 |
| `Search E-Mail` | Code | 80 | Aramada kullanılan e-posta | 22 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Contact Industry Group

İlgili kişilerin sektör grupları

> Tablo numarası 5058. SQL adı: Business Central'da `[ŞİRKET ADI$Contact Industry Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact Industry Group]`.

**Birincil anahtar:** `Contact No.`, `Industry Group Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Industry Group Code` | Code | 10 | Sektör grubu kodu | 2 |
| `Industry Group Description` | Text | 100 | Sektör grubu açıklaması; FlowField, SQL'de yok, kaynağı Industry Group | 3 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Industry Group Code` | [`Industry Group`](#industry-group) | Code ile eşleşir |

## Industry Group

Sektör grubu tanımları

> Tablo numarası 5057. SQL adı: Business Central'da `[ŞİRKET ADI$Industry Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Industry Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `No. of Contacts` | Integer |  | İlgili kişi sayısı; FlowField, SQL'de yok, kaynağı Contact Industry Group | 3 |

## Contact Job Responsibility

İlgili kişilerin görev sorumlulukları

> Tablo numarası 5067. SQL adı: Business Central'da `[ŞİRKET ADI$Contact Job Responsibility$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact Job Responsibility]`.

**Birincil anahtar:** `Contact No.`, `Job Responsibility Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Job Responsibility Code` | Code | 10 | Görev sorumluluğu kodu | 2 |
| `Job Responsibility Description` | Text | 100 | Görev sorumluluğu açıklaması; FlowField, SQL'de yok, kaynağı Job Responsibility | 3 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 4 |
| `Contact Company Name` | Text | 100 | İlgili kişinin şirketi; FlowField, SQL'de yok, kaynağı Contact | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Job Responsibility Code` | [`Job Responsibility`](#job-responsibility) | Code ile eşleşir |

## Job Responsibility

Görev sorumluluğu tanımları

> Tablo numarası 5066. SQL adı: Business Central'da `[ŞİRKET ADI$Job Responsibility$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Job Responsibility]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `No. of Contacts` | Integer |  | İlgili kişi sayısı; FlowField, SQL'de yok, kaynağı Contact Job Responsibility | 3 |

## Contact Mailing Group

İlgili kişilerin posta grupları

> Tablo numarası 5056. SQL adı: Business Central'da `[ŞİRKET ADI$Contact Mailing Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact Mailing Group]`.

**Birincil anahtar:** `Contact No.`, `Mailing Group Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Mailing Group Code` | Code | 10 | Posta grubu kodu | 2 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 3 |
| `Contact Company Name` | Text | 100 | İlgili kişinin şirketi; FlowField, SQL'de yok, kaynağı Contact | 4 |
| `Mailing Group Description` | Text | 100 | Posta grubu açıklaması; FlowField, SQL'de yok, kaynağı Mailing Group | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Mailing Group Code` | [`Mailing Group`](#mailing-group) | Code ile eşleşir |

## Mailing Group

Posta grubu tanımları

> Tablo numarası 5055. SQL adı: Business Central'da `[ŞİRKET ADI$Mailing Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Mailing Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `No. of Contacts` | Integer |  | İlgili kişi sayısı; FlowField, SQL'de yok, kaynağı Contact Mailing Group | 3 |

## Contact Web Source

İlgili kişiler için web kaynakları

> Tablo numarası 5060. SQL adı: Business Central'da `[ŞİRKET ADI$Contact Web Source$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact Web Source]`.

**Birincil anahtar:** `Contact No.`, `Web Source Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Web Source Code` | Code | 10 | Web kaynağı kodu | 2 |
| `Search Word` | Text | 30 | Aranan sözcük | 3 |
| `Web Source Description` | Text | 100 | Web kaynağı açıklaması; FlowField, SQL'de yok, kaynağı Web Source | 4 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Web Source Code` | [`Web Source`](#web-source) | Code ile eşleşir |

## Web Source

Web kaynağı tanımları

> Tablo numarası 5059. SQL adı: Business Central'da `[ŞİRKET ADI$Web Source$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Web Source]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `URL` | Text | 250 | Web adresi | 3 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Rlshp. Mgt. Comment Line | 4 |

## Contact Profile Answer

İlgili kişilerin profil yanıtları

> Tablo numarası 5089. SQL adı: Business Central'da `[ŞİRKET ADI$Contact Profile Answer$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact Profile Answer]`.

**Birincil anahtar:** `Contact No.`, `Profile Questionnaire Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Contact Company No.` | Code | 20 | İlgili kişinin şirket numarası | 2 |
| `Profile Questionnaire Code` | Code | 20 | Profil anketi kodu | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Answer` | Text | 250 | Yanıt; FlowField, SQL'de yok, kaynağı Profile Questionnaire Line | 5 |
| `Contact Company Name` | Text | 100 | İlgili kişinin şirketi; FlowField, SQL'de yok, kaynağı Contact | 6 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 7 |
| `Profile Questionnaire Priority` | Enum |  | Profil anketi önceliği (0 Çok düşük, 1 Düşük, 2 Normal, 3 Yüksek, 4 Çok yüksek) | 8 |
| `Answer Priority` | Enum |  | Yanıt önceliği (0 Çok düşük (gizli), 1 Düşük, 2 Normal, 3 Yüksek, 4 Çok yüksek) | 9 |
| `Last Date Updated` | Date |  | Son güncelleme tarihi | 10 |
| `Questions Answered (%)` | Decimal |  | Yanıtlanan soru oranı (%) | 11 |
| `Profile Questionnaire Value` | Text | 250 | Profil anketi değeri | 5088 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Contact Company No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Profile Questionnaire Code` | [`Profile Questionnaire Header`](#profile-questionnaire-header) | Code ile eşleşir |
| `Line No.` | [`Profile Questionnaire Line`](#profile-questionnaire-line) | Line No. ile eşleşir; Profile Questionnaire Code = Profile Questionnaire Code |

## Profile Questionnaire Header

Profil anketi başlıkları

> Tablo numarası 5087. SQL adı: Business Central'da `[ŞİRKET ADI$Profile Questionnaire Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Profile Questionnaire Header]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Contact Type` | Enum |  | İlgili kişi türü (0 boş, 1 Şirketler, 2 Kişiler) | 3 |
| `Business Relation Code` | Code | 10 | İş ilişkisi kodu | 4 |
| `Priority` | Enum |  | Öncelik (0 Çok düşük, 1 Düşük, 2 Normal, 3 Yüksek, 4 Çok yüksek) | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Business Relation Code` | [`Business Relation`](#business-relation) | Code ile eşleşir |

## Profile Questionnaire Line

Profil anketi soru ve yanıtları

> Tablo numarası 5088. SQL adı: Business Central'da `[ŞİRKET ADI$Profile Questionnaire Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Profile Questionnaire Line]`.

**Birincil anahtar:** `Profile Questionnaire Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Profile Questionnaire Code` | Code | 20 | Profil anketi kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Enum |  | Tür (0 Soru, 1 Yanıt) | 3 |
| `Description` | Text | 250 | Açıklama | 4 |
| `Multiple Answers` | Boolean |  | Birden çok yanıt | 5 |
| `Auto Contact Classification` | Boolean |  | Kendiliğinden sınıflama | 6 |
| `Customer Class. Field` | Enum |  | Müşteri sınıflama alanı (0 boş, 1 Satış, 2 Kâr, 3 Satış sıklığı (yılda fatura), 4 Ortalama fatura tutarı, 5 İskonto (%), 6 Ortalama gecikme (gün)) | 7 |
| `Vendor Class. Field` | Enum |  | Satıcı sınıflama alanı (0 boş, 1 Alış, 2 Alış sıklığı (yılda fatura), 3 Ortalama alış tutarı, 4 İskonto (%), 5 Ortalama gecikme (gün)) | 8 |
| `Contact Class. Field` | Enum |  | İlgili kişi sınıflama alanı (0 boş, 1 Etkileşim sayısı, 2 Etkileşim sıklığı (yılda), 3 Ortalama etkileşim maliyeti, 4 Ortalama etkileşim süresi (dakika), 5 Kazanılan fırsat (%), 6 Puan) | 9 |
| `Starting Date Formula` | DateFormula |  | Başlangıç tarihi formülü | 10 |
| `Ending Date Formula` | DateFormula |  | Bitiş tarihi formülü | 11 |
| `Classification Method` | Option |  | Sınıflama yöntemi (0 boş, 1 Tanımlı değer, 2 Değerin yüzdesi, 3 Kişilerin yüzdesi) | 12 |
| `Sorting Method` | Option |  | Sıralama yöntemi (0 boş, 1 Azalan, 2 Artan) | 13 |
| `From Value` | Decimal |  | Alt değer | 14 |
| `To Value` | Decimal |  | Üst değer | 15 |
| `No. of Contacts` | Integer |  | İlgili kişi sayısı; FlowField, SQL'de yok, kaynağı Contact Profile Answer | 16 |
| `Priority` | Enum |  | Öncelik (0 Çok düşük (gizli), 1 Düşük, 2 Normal, 3 Yüksek, 4 Çok yüksek) | 17 |
| `No. of Decimals` | Integer |  | Ondalık basamak sayısı | 18 |
| `Min. % Questions Answered` | Decimal |  | Yanıtlanması gereken en az oran (%) | 19 |
| `Wizard Step` | Option |  | Sihirbaz adımı | 9501 |
| `Interval Option` | Option |  | Aralık seçeneği (0 En az, 1 En çok, 2 Aralık) | 9502 |
| `Answer Option` | Option |  | Yanıt seçeneği (0 Yüksek/düşük, 1 ABC, 2 Özel) | 9503 |
| `Answer Description` | Text | 250 | Yanıt açıklaması | 9504 |
| `Wizard From Value` | Decimal |  | Sihirbaz: alt değer | 9505 |
| `Wizard To Value` | Decimal |  | Sihirbaz: üst değer | 9506 |
| `Wizard From Line No.` | Integer |  | Sihirbaz: başlangıç satır numarası | 9707 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Profile Questionnaire Code` | [`Profile Questionnaire Header`](#profile-questionnaire-header) | Code ile eşleşir |

## Organizational Level

Kurumsal düzeyler

> Tablo numarası 5070. SQL adı: Business Central'da `[ŞİRKET ADI$Organizational Level$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Organizational Level]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Salutation

Hitaplar

> Tablo numarası 5068. SQL adı: Business Central'da `[ŞİRKET ADI$Salutation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Salutation]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Salutation Formula

Hitap kalıpları

> Tablo numarası 5069. SQL adı: Business Central'da `[ŞİRKET ADI$Salutation Formula$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Salutation Formula]`.

**Birincil anahtar:** `Salutation Code`, `Language Code`, `Salutation Type`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Salutation Code` | Code | 10 | Hitap kodu | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Salutation Type` | Enum |  | Hitap türü (0 Resmî, 1 Samimi) | 3 |
| `Salutation` | Text | 50 | Hitap | 4 |
| `Name 1` | Enum |  | 1. ad alanı (0 boş, 1 Görev unvanı, 2 Ad, 3 İkinci ad, 4 Soyadı, 5 Baş harfler, 6 Şirket adı) | 5 |
| `Name 2` | Enum |  | 2. ad alanı (0 boş, 1 Görev unvanı, 2 Ad, 3 İkinci ad, 4 Soyadı, 5 Baş harfler, 6 Şirket adı) | 6 |
| `Name 3` | Enum |  | 3. ad alanı (0 boş, 1 Görev unvanı, 2 Ad, 3 İkinci ad, 4 Soyadı, 5 Baş harfler, 6 Şirket adı) | 7 |
| `Name 4` | Enum |  | 4. ad alanı (0 boş, 1 Görev unvanı, 2 Ad, 3 İkinci ad, 4 Soyadı, 5 Baş harfler, 6 Şirket adı) | 8 |
| `Name 5` | Enum |  | 5. ad alanı (0 boş, 1 Görev unvanı, 2 Ad, 3 İkinci ad, 4 Soyadı, 5 Baş harfler, 6 Şirket adı) | 9 |
| `Contact No. Filter` | Code | 20 | İlgili kişi numarası süzgeci; FlowFilter, SQL'de yok | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Salutation Code` | [`Salutation`](#salutation) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Interaction Log Entry

Etkileşim kayıtları (arama, e-posta, toplantı)

> Tablo numarası 5065. SQL adı: Business Central'da `[ŞİRKET ADI$Interaction Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Interaction Log Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 2 |
| `Contact Company No.` | Code | 20 | İlgili kişinin şirket numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Information Flow` | Option |  | Bilgi akışı (0 boş, 1 Çıkış, 2 Giriş) | 6 |
| `Initiated By` | Option |  | Başlatan taraf (0 boş, 1 Biz, 2 Karşı taraf) | 7 |
| `Attachment No.` | Integer |  | Ek numarası | 8 |
| `Cost (LCY)` | Decimal |  | Maliyet, yerel para biriminde | 9 |
| `Duration (Min.)` | Decimal |  | Süre (dakika) | 10 |
| `User ID` | Code | 50 | Kullanıcı | 11 |
| `Interaction Group Code` | Code | 10 | Etkileşim grubu kodu | 12 |
| `Interaction Template Code` | Code | 10 | Etkileşim şablonu kodu | 13 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 14 |
| `Campaign Entry No.` | Integer |  | Kampanya hareketi numarası | 15 |
| `Campaign Response` | Boolean |  | Kampanyaya yanıt | 16 |
| `Campaign Target` | Boolean |  | Kampanya hedefi | 17 |
| `Segment No.` | Code | 20 | Segment numarası | 18 |
| `Evaluation` | Enum |  | Değerlendirme (0 boş, 1 Çok olumlu, 2 Olumlu, 3 Nötr, 4 Olumsuz, 5 Çok olumsuz) | 19 |
| `Time of Interaction` | Time |  | Etkileşim saati | 20 |
| `Attempt Failed` | Boolean |  | Ulaşılamadı | 21 |
| `To-do No.` | Code | 20 | Görev numarası | 23 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 24 |
| `Delivery Status` | Enum |  | Teslim durumu (0 boş, 1 Sürüyor, 2 Hata) | 25 |
| `Canceled` | Boolean |  | İptal edildi | 26 |
| `Correspondence Type` | Enum |  | Yazışma türü (0 boş, 1 Kâğıt, 2 E-posta) | 27 |
| `Contact Alt. Address Code` | Code | 10 | İlgili kişinin alternatif adres kodu | 28 |
| `Logged Segment Entry No.` | Integer |  | Kaydedilmiş segment numarası | 29 |
| `Document Type` | Enum |  | Belge türü | 30 |
| `Document No.` | Code | 20 | Belge numarası | 31 |
| `Version No.` | Integer |  | Sürüm numarası | 32 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 33 |
| `Contact Via` | Text | 80 | İletişim yolu | 34 |
| `Send Word Docs. as Attmt.` | Boolean |  | Word belgesini ek olarak gönder | 35 |
| `Interaction Language Code` | Code | 10 | Etkileşim dili kodu | 36 |
| `E-Mail Logged` | Boolean |  | E-posta kaydedildi | 37 |
| `Subject` | Text | 100 | Konu | 38 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 39 |
| `Contact Company Name` | Text | 100 | İlgili kişinin şirketi; FlowField, SQL'de yok, kaynağı Contact | 40 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Inter. Log Entry Comment Line | 43 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 44 |
| `Postponed` | Boolean |  | Ertelendi | 45 |
| `Word Template Code` | Code | 30 | Word şablonu kodu | 46 |
| `Merged` | Boolean |  | Birleştirildi | 47 |
| `Modified Word Template` | Integer |  | Değiştirilen Word şablonu | 48 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Contact Company No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Attachment No.` | [`Attachment`](#attachment) | No. ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Interaction Group Code` | [`Interaction Group`](#interaction-group) | Code ile eşleşir |
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Campaign No.` | [`Campaign`](#campaign) | No. ile eşleşir |
| `Campaign Entry No.` | [`Campaign Entry`](#campaign-entry) | Entry No. ile eşleşir; Campaign No. = Campaign No. |
| `To-do No.` | [`To-do`](#to-do) | No. ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Contact Alt. Address Code` | [`Contact Alt. Address`](#contact-alt-address) | Code ile eşleşir; Contact No. = Contact No. |
| `Logged Segment Entry No.` | [`Logged Segment`](#logged-segment) | Entry No. ile eşleşir |
| `Interaction Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Opportunity No.` | [`Opportunity`](#opportunity) | No. ile eşleşir |

## Interaction Template

Etkileşim şablonları

> Tablo numarası 5064. SQL adı: Business Central'da `[ŞİRKET ADI$Interaction Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Interaction Template]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Interaction Group Code` | Code | 10 | Etkileşim grubu kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 4 |
| `Unit Duration (Min.)` | Decimal |  | Birim süre (dakika) | 5 |
| `Information Flow` | Option |  | Bilgi akışı (0 boş, 1 Çıkış, 2 Giriş) | 6 |
| `Initiated By` | Option |  | Başlatan taraf (0 boş, 1 Biz, 2 Karşı taraf) | 7 |
| `Attachment No.` | Integer |  | Ek numarası; FlowField, SQL'de yok, kaynağı Interaction Tmpl. Language | 8 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 9 |
| `Campaign Target` | Boolean |  | Kampanya hedefi | 10 |
| `Campaign Response` | Boolean |  | Kampanyaya yanıt | 11 |
| `Correspondence Type (Default)` | Enum |  | Varsayılan yazışma türü (0 boş, 1 Kâğıt, 2 E-posta) | 12 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 13 |
| `No. of Interactions` | Integer |  | Etkileşim sayısı; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 14 |
| `Cost (LCY)` | Decimal |  | Maliyet, yerel para biriminde; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 15 |
| `Duration (Min.)` | Decimal |  | Süre (dakika); FlowField, SQL'de yok, kaynağı Interaction Log Entry | 16 |
| `Language Code (Default)` | Code | 10 | Varsayılan dil kodu | 17 |
| `Wizard Action` | Enum |  | Sihirbaz işlemi (0 boş, 1 Açık, 2 İçe aktarma, 3 Birleştir) | 18 |
| `Ignore Contact Corres. Type` | Boolean |  | İlgili kişinin yazışma türünü yok say | 19 |
| `Word Template Code` | Code | 30 | Word şablonu kodu | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Interaction Group Code` | [`Interaction Group`](#interaction-group) | Code ile eşleşir |
| `Campaign No.` | [`Campaign`](#campaign) | No. ile eşleşir |
| `Language Code (Default)` | [`Interaction Tmpl. Language`](#interaction-tmpl-language) | Language Code ile eşleşir; Interaction Template Code = Code |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Code ile eşleşir |

## Interaction Group

Etkileşim grupları

> Tablo numarası 5063. SQL adı: Business Central'da `[ŞİRKET ADI$Interaction Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Interaction Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 3 |
| `No. of Interactions` | Integer |  | Etkileşim sayısı; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 4 |
| `Cost (LCY)` | Decimal |  | Maliyet, yerel para biriminde; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 5 |
| `Duration (Min.)` | Decimal |  | Süre (dakika); FlowField, SQL'de yok, kaynağı Interaction Log Entry | 6 |

## Attachment

CRM ekleri

> Tablo numarası 5062. SQL adı: Business Central'da `[ŞİRKET ADI$Attachment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Attachment]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Attachment File` | Blob |  | Ek dosyası | 2 |
| `Storage Type` | Enum |  | Saklama türü (0 Veritabanında, 1 Dosyada, 2 Exchange deposu) | 3 |
| `Storage Pointer` | Text | 250 | Saklama yeri | 4 |
| `File Extension` | Text | 250 | Dosya uzantısı | 5 |
| `Read Only` | Boolean |  | Salt okunur | 6 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 7 |
| `Last Time Modified` | Time |  | Son değişiklik saati | 8 |
| `Merge Source` | Blob |  | Birleştirme kaynağı | 13 |
| `Email Message ID` | Blob |  | E-posta mesaj numarası | 14 |
| `Email Entry ID` | Blob |  | E-posta kayıt numarası | 15 |
| `Email Message Checksum` | Integer |  | E-posta sağlama değeri | 16 |
| `Email Message Url` | Blob |  | E-posta bağlantısı | 17 |

## Campaign

Kampanyalar

> Tablo numarası 5071. SQL adı: Business Central'da `[ŞİRKET ADI$Campaign$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Campaign]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Kampanya numarası | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Starting Date` | Date |  | Başlangıç tarihi | 3 |
| `Ending Date` | Date |  | Bitiş tarihi | 4 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 5 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Rlshp. Mgt. Comment Line | 6 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 7 |
| `No. Series` | Code | 20 | Numara serisi | 8 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 9 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 10 |
| `Status Code` | Code | 10 | Durum kodu | 11 |
| `Target Contacts Contacted` | Integer |  | Ulaşılan hedef kişi sayısı; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 12 |
| `Contacts Responded` | Integer |  | Yanıt veren kişi sayısı; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 13 |
| `Duration (Min.)` | Decimal |  | Süre (dakika); FlowField, SQL'de yok, kaynağı Interaction Log Entry | 14 |
| `Cost (LCY)` | Decimal |  | Maliyet, yerel para biriminde; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 16 |
| `No. of Opportunities` | Integer |  | Fırsat sayısı; FlowField, SQL'de yok, kaynağı Opportunity Entry | 17 |
| `Estimated Value (LCY)` | Decimal |  | Tahmini değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 18 |
| `Calcd. Current Value (LCY)` | Decimal |  | Hesaplanan güncel değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 19 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 20 |
| `Action Taken Filter` | Enum |  | Yapılan işlem süzgeci (0 boş, 1 Sonraki, 2 Önceki, 3 Güncellendi, 4 Atlandı, 5 Kazanıldı, 6 Kaybedildi); FlowFilter, SQL'de yok | 23 |
| `Sales Cycle Filter` | Code | 10 | Satış döngüsü süzgeci; FlowFilter, SQL'de yok | 24 |
| `Sales Cycle Stage Filter` | Integer |  | Satış döngüsü aşaması süzgeci; FlowFilter, SQL'de yok | 25 |
| `Probability % Filter` | Decimal |  | Olasılık (%) süzgeci; FlowFilter, SQL'de yok | 26 |
| `Completed % Filter` | Decimal |  | Tamamlanma (%) süzgeci; FlowFilter, SQL'de yok | 27 |
| `Contact Filter` | Code | 20 | İlgili kişi süzgeci; FlowFilter, SQL'de yok | 28 |
| `Contact Company Filter` | Code | 20 | İlgili kişinin şirketi süzgeci; FlowFilter, SQL'de yok | 29 |
| `Estimated Value Filter` | Decimal |  | Tahmini değer süzgeci; FlowFilter, SQL'de yok | 30 |
| `Calcd. Current Value Filter` | Decimal |  | Hesaplanan güncel değer süzgeci; FlowFilter, SQL'de yok | 31 |
| `Chances of Success % Filter` | Decimal |  | Başarı olasılığı (%) süzgeci; FlowFilter, SQL'de yok | 32 |
| `Task Status Filter` | Enum |  | Görev durumu süzgeci (0 Başlamadı, 1 Sürüyor, 2 Tamamlandı, 3 Bekliyor, 4 Ertelendi); FlowFilter, SQL'de yok | 33 |
| `Task Closed Filter` | Boolean |  | Görev kapandı süzgeci; FlowFilter, SQL'de yok | 34 |
| `Priority Filter` | Option |  | Öncelik süzgeci (0 Düşük, 1 Normal, 2 Yüksek); FlowFilter, SQL'de yok | 35 |
| `Team Filter` | Code | 10 | Ekip süzgeci; FlowFilter, SQL'de yok | 36 |
| `Salesperson Filter` | Code | 20 | Satış temsilcisi süzgeci; FlowFilter, SQL'de yok | 37 |
| `Opportunity Entry Exists` | Boolean |  | Fırsat kaydı var; FlowField, SQL'de yok, kaynağı Opportunity Entry | 38 |
| `Task Entry Exists` | Boolean |  | Görev kaydı var; FlowField, SQL'de yok, kaynağı To-do | 39 |
| `Close Opportunity Filter` | Code | 10 | Fırsat kapatma kodu süzgeci; FlowFilter, SQL'de yok | 40 |
| `Activated` | Boolean |  | Etkinleştirildi; FlowField, SQL'de yok, kaynağı Campaign Target Group | 41 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Status Code` | [`Campaign Status`](#campaign-status) | Code ile eşleşir |

## Campaign Entry

Kampanya hareketleri

> Tablo numarası 5072. SQL adı: Business Central'da `[ŞİRKET ADI$Campaign Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Campaign Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Date` | Date |  | Tarih | 4 |
| `User ID` | Code | 50 | Kullanıcı | 5 |
| `Segment No.` | Code | 20 | Segment numarası | 6 |
| `Canceled` | Boolean |  | İptal edildi | 7 |
| `No. of Interactions` | Integer |  | Etkileşim sayısı; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 8 |
| `Cost (LCY)` | Decimal |  | Maliyet, yerel para biriminde; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 10 |
| `Duration (Min.)` | Decimal |  | Süre (dakika); FlowField, SQL'de yok, kaynağı Interaction Log Entry | 11 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 12 |
| `Register No.` | Integer |  | Kayıt defteri numarası | 13 |
| `Document Type` | Enum |  | Belge türü | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Campaign No.` | [`Campaign`](#campaign) | No. ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Segment No.` | [`Segment Header`](#segment-header) | No. ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Register No.` | [`Logged Segment`](#logged-segment) | Entry No. ile eşleşir |

## Campaign Status

Kampanya durumları

> Tablo numarası 5073. SQL adı: Business Central'da `[ŞİRKET ADI$Campaign Status$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Campaign Status]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Campaign Target Group

Kampanyanın hedef grubu

> Tablo numarası 7030. SQL adı: Business Central'da `[ŞİRKET ADI$Campaign Target Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Campaign Target Group]`.

**Birincil anahtar:** `Type`, `No.`, `Campaign No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Option |  | Tür (0 Müşteri, 1 İlgili kişi) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Type = Customer iken |
| `No.` | [`Contact`](#contact) | No. ile eşleşir; Type = Contact iken |
| `Campaign No.` | [`Campaign`](#campaign) | No. ile eşleşir |

## Opportunity

Satış fırsatları

> Tablo numarası 5092. SQL adı: Business Central'da `[ŞİRKET ADI$Opportunity$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Opportunity]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Fırsat numarası | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 3 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 4 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5 |
| `Contact Company No.` | Code | 20 | İlgili kişinin şirket numarası | 6 |
| `Sales Cycle Code` | Code | 10 | Satış döngüsü kodu | 7 |
| `Sales Document No.` | Code | 20 | Satış belgesi numarası | 8 |
| `Creation Date` | Date |  | Oluşturma tarihi | 9 |
| `Status` | Enum |  | Durum (0 Başlamadı, 1 Sürüyor, 2 Kazanıldı, 3 Kaybedildi) | 10 |
| `Priority` | Enum |  | Öncelik (0 Düşük, 1 Normal, 2 Yüksek) | 11 |
| `Closed` | Boolean |  | Kapandı | 12 |
| `Date Closed` | Date |  | Kapanış tarihi | 13 |
| `No. Series` | Code | 20 | Numara serisi | 15 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Rlshp. Mgt. Comment Line | 16 |
| `Current Sales Cycle Stage` | Integer |  | Geçerli satış döngüsü aşaması; FlowField, SQL'de yok, kaynağı Opportunity Entry | 17 |
| `Estimated Value (LCY)` | Decimal |  | Tahmini değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 18 |
| `Probability %` | Decimal |  | Olasılık (%); FlowField, SQL'de yok, kaynağı Opportunity Entry | 19 |
| `Calcd. Current Value (LCY)` | Decimal |  | Hesaplanan güncel değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 20 |
| `Chances of Success %` | Decimal |  | Başarı olasılığı (%); FlowField, SQL'de yok, kaynağı Opportunity Entry | 21 |
| `Completed %` | Decimal |  | Tamamlanma (%); FlowField, SQL'de yok, kaynağı Opportunity Entry | 22 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 23 |
| `Contact Company Name` | Text | 100 | İlgili kişinin şirketi; FlowField, SQL'de yok, kaynağı Contact | 24 |
| `Salesperson Name` | Text | 50 | Satış temsilcisi adı; FlowField, SQL'de yok, kaynağı Salesperson/Purchaser | 25 |
| `Campaign Description` | Text | 100 | Kampanya açıklaması; FlowField, SQL'de yok, kaynağı Campaign | 26 |
| `Segment No.` | Code | 20 | Segment numarası | 27 |
| `Estimated Closing Date` | Date |  | Tahmini kapanış tarihi; FlowField, SQL'de yok, kaynağı Opportunity Entry | 28 |
| `Sales Document Type` | Enum |  | Satış belgesi türü (0 boş, 1 Teklif, 2 Sipariş, 3 Kaydedilmiş fatura) | 29 |
| `No. of Interactions` | Integer |  | Etkileşim sayısı; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 30 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Wizard Step` | Option |  | Sihirbaz adımı | 9501 |
| `Activate First Stage` | Boolean |  | İlk aşamayı etkinleştir | 9502 |
| `Segment Description` | Text | 100 | Segment açıklaması | 9503 |
| `Wizard Estimated Value (LCY)` | Decimal |  | Sihirbaz: tahmini değer, yerel para biriminde | 9504 |
| `Wizard Chances of Success %` | Decimal |  | Sihirbaz: başarı olasılığı (%) | 9505 |
| `Wizard Estimated Closing Date` | Date |  | Sihirbaz: tahmini kapanış tarihi | 9506 |
| `Wizard Contact Name` | Text | 100 | Sihirbaz: ilgili kişi adı | 9507 |
| `Wizard Campaign Description` | Text | 100 | Sihirbaz: kampanya açıklaması | 9508 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Campaign No.` | [`Campaign`](#campaign) | No. ile eşleşir |
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Contact Company No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Sales Cycle Code` | [`Sales Cycle`](#sales-cycle) | Code ile eşleşir |
| `Sales Document No.` | [`Sales Header`](05-satis.md#sales-header) | No. ile eşleşir; Sell-to Contact No. = Contact No.; Sales Document Type = Quote iken |
| `Sales Document No.` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | No. ile eşleşir; Sell-to Contact No. = Contact No.; Sales Document Type = Posted Invoice iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Segment No.` | [`Segment Header`](#segment-header) | No. ile eşleşir |

## Opportunity Entry

Fırsatların aşama geçmişi

> Tablo numarası 5093. SQL adı: Business Central'da `[ŞİRKET ADI$Opportunity Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Opportunity Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 2 |
| `Sales Cycle Code` | Code | 10 | Satış döngüsü kodu | 3 |
| `Sales Cycle Stage` | Integer |  | Satış döngüsü aşaması | 4 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5 |
| `Contact Company No.` | Code | 20 | İlgili kişinin şirket numarası | 6 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 7 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 8 |
| `Date of Change` | Date |  | Değişiklik tarihi | 9 |
| `Active` | Boolean |  | Etkin | 10 |
| `Date Closed` | Date |  | Kapanış tarihi | 11 |
| `Days Open` | Decimal |  | Açık kaldığı gün | 12 |
| `Action Taken` | Enum |  | Yapılan işlem (0 boş, 1 Sonraki, 2 Önceki, 3 Güncellendi, 4 Atlandı, 5 Kazanıldı, 6 Kaybedildi) | 13 |
| `Estimated Value (LCY)` | Decimal |  | Tahmini değer, yerel para biriminde | 14 |
| `Calcd. Current Value (LCY)` | Decimal |  | Hesaplanan güncel değer, yerel para biriminde | 15 |
| `Completed %` | Decimal |  | Tamamlanma (%) | 16 |
| `Chances of Success %` | Decimal |  | Başarı olasılığı (%) | 17 |
| `Probability %` | Decimal |  | Olasılık (%) | 18 |
| `Close Opportunity Code` | Code | 10 | Fırsat kapatma kodu | 19 |
| `Previous Sales Cycle Stage` | Integer |  | Önceki satış döngüsü aşaması | 20 |
| `Estimated Close Date` | Date |  | Tahmini kapanış tarihi | 21 |
| `Wizard Step` | Option |  | Sihirbaz adımı | 9501 |
| `Cancel Old To Do` | Boolean |  | Eski görevi iptal et | 9502 |
| `Action Type` | Option |  | İşlem türü (0 boş, 1 İlk, 2 Sonraki, 3 Önceki, 4 Atla, 5 Güncelle, 6 Atlama) | 9503 |
| `Sales Cycle Stage Description` | Text | 100 | Satış döngüsü aşaması açıklaması | 9504 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Opportunity No.` | [`Opportunity`](#opportunity) | No. ile eşleşir |
| `Sales Cycle Code` | [`Sales Cycle`](#sales-cycle) | Code ile eşleşir |
| `Sales Cycle Stage` | [`Sales Cycle Stage`](#sales-cycle-stage) | Stage ile eşleşir; Sales Cycle Code = Sales Cycle Code |
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Contact Company No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Campaign No.` | [`Campaign`](#campaign) | No. ile eşleşir |
| `Close Opportunity Code` | [`Close Opportunity Code`](#close-opportunity-code) | Code ile eşleşir; Action Taken = Won iken |
| `Previous Sales Cycle Stage` | [`Sales Cycle Stage`](#sales-cycle-stage) | Stage ile eşleşir; Sales Cycle Code = Sales Cycle Code |

## Sales Cycle

Satış döngüleri

> Tablo numarası 5090. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Cycle$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Cycle]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Probability Calculation` | Option |  | Olasılık hesaplama yöntemi (0 Çarpma, 1 Toplama, 2 Başarı şansı %, 3 Tamamlanan %) | 3 |
| `Blocked` | Boolean |  | Bloke | 4 |
| `No. of Opportunities` | Integer |  | Fırsat sayısı; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5 |
| `Estimated Value (LCY)` | Decimal |  | Tahmini değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 6 |
| `Calcd. Current Value (LCY)` | Decimal |  | Hesaplanan güncel değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 7 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Rlshp. Mgt. Comment Line | 8 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 9 |

## Sales Cycle Stage

Satış döngüsünün aşamaları

> Tablo numarası 5091. SQL adı: Business Central'da `[ŞİRKET ADI$Sales Cycle Stage$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Sales Cycle Stage]`.

**Birincil anahtar:** `Sales Cycle Code`, `Stage`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Sales Cycle Code` | Code | 10 | Satış döngüsü kodu | 1 |
| `Stage` | Integer |  | Aşama numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Completed %` | Decimal |  | Tamamlanma (%) | 4 |
| `Activity Code` | Code | 10 | Aktivite kodu | 5 |
| `Quote Required` | Boolean |  | Teklif zorunlu | 6 |
| `Allow Skip` | Boolean |  | Atlamaya izin ver | 7 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Rlshp. Mgt. Comment Line | 8 |
| `No. of Opportunities` | Integer |  | Fırsat sayısı; FlowField, SQL'de yok, kaynağı Opportunity Entry | 9 |
| `Estimated Value (LCY)` | Decimal |  | Tahmini değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 10 |
| `Calcd. Current Value (LCY)` | Decimal |  | Hesaplanan güncel değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 11 |
| `Average No. of Days` | Decimal |  | Ortalama gün sayısı; FlowField, SQL'de yok, kaynağı Opportunity Entry | 12 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 13 |
| `Date Formula` | DateFormula |  | Tarih formülü | 14 |
| `Chances of Success %` | Decimal |  | Başarı olasılığı (%) | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sales Cycle Code` | [`Sales Cycle`](#sales-cycle) | Code ile eşleşir |
| `Activity Code` | [`Activity`](#activity) | Code ile eşleşir |

## Close Opportunity Code

Fırsat kapatma nedenleri

> Tablo numarası 5094. SQL adı: Business Central'da `[ŞİRKET ADI$Close Opportunity Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Close Opportunity Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `No. of Opportunities` | Integer |  | Fırsat sayısı; FlowField, SQL'de yok, kaynağı Opportunity Entry | 3 |
| `Type` | Option |  | Tür (0 Kazanıldı, 1 Kaybedildi) | 4 |

## Segment Header

Segment başlıkları

> Tablo numarası 5076. SQL adı: Business Central'da `[ŞİRKET ADI$Segment Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Segment Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 3 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 4 |
| `Correspondence Type (Default)` | Enum |  | Varsayılan yazışma türü (0 boş, 1 Kâğıt, 2 E-posta) | 5 |
| `Interaction Template Code` | Code | 10 | Etkileşim şablonu kodu | 6 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 7 |
| `Unit Duration (Min.)` | Decimal |  | Birim süre (dakika) | 8 |
| `Attachment No.` | Integer |  | Ek numarası; FlowField, SQL'de yok, kaynağı Segment Interaction Language | 9 |
| `Date` | Date |  | Tarih | 10 |
| `Campaign Target` | Boolean |  | Kampanya hedefi | 11 |
| `Information Flow` | Option |  | Bilgi akışı (0 boş, 1 Çıkış, 2 Giriş) | 12 |
| `Initiated By` | Option |  | Başlatan taraf (0 boş, 1 Biz, 2 Karşı taraf) | 13 |
| `No. Series` | Code | 20 | Numara serisi | 14 |
| `Campaign Response` | Boolean |  | Kampanyaya yanıt | 15 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Segment Line | 16 |
| `Cost (LCY)` | Decimal |  | Maliyet, yerel para biriminde; FlowField, SQL'de yok, kaynağı Segment Line | 17 |
| `Duration (Min.)` | Decimal |  | Süre (dakika); FlowField, SQL'de yok, kaynağı Segment Line | 18 |
| `Language Code (Default)` | Code | 10 | Varsayılan dil kodu | 19 |
| `Interaction Group Code` | Code | 10 | Etkileşim grubu kodu | 20 |
| `No. of Criteria Actions` | Integer |  | Ölçüt işlemi sayısı; FlowField, SQL'de yok, kaynağı Segment Criteria Line | 21 |
| `Send Word Docs. as Attmt.` | Boolean |  | Word belgesini ek olarak gönder | 22 |
| `Ignore Contact Corres. Type` | Boolean |  | İlgili kişinin yazışma türünü yok say | 23 |
| `Subject (Default)` | Text | 100 | Varsayılan konu | 24 |
| `Campaign Description` | Text | 100 | Kampanya açıklaması; FlowField, SQL'de yok, kaynağı Campaign | 25 |
| `Word Template Code` | Code | 30 | Word şablonu kodu | 26 |
| `Modified Word Template` | Integer |  | Değiştirilen Word şablonu; FlowField, SQL'de yok, kaynağı Segment Interaction Language | 27 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Campaign No.` | [`Campaign`](#campaign) | No. ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Language Code (Default)` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Interaction Group Code` | [`Interaction Group`](#interaction-group) | Code ile eşleşir |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Code ile eşleşir |

## Segment Line

Segmentteki ilgili kişiler

> Tablo numarası 5077. SQL adı: Business Central'da `[ŞİRKET ADI$Segment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Segment Line]`.

**Birincil anahtar:** `Segment No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Segment No.` | Code | 20 | Segment numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 3 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 4 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 5 |
| `Correspondence Type` | Enum |  | Yazışma türü (0 boş, 1 Kâğıt, 2 E-posta) | 6 |
| `Interaction Template Code` | Code | 10 | Etkileşim şablonu kodu | 7 |
| `Cost (LCY)` | Decimal |  | Maliyet, yerel para biriminde | 8 |
| `Duration (Min.)` | Decimal |  | Süre (dakika) | 9 |
| `Attachment No.` | Integer |  | Ek numarası | 10 |
| `Campaign Response` | Boolean |  | Kampanyaya yanıt | 11 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 12 |
| `Information Flow` | Option |  | Bilgi akışı (0 boş, 1 Çıkış, 2 Giriş) | 13 |
| `Initiated By` | Option |  | Başlatan taraf (0 boş, 1 Biz, 2 Karşı taraf) | 14 |
| `Contact Alt. Address Code` | Code | 10 | İlgili kişinin alternatif adres kodu | 15 |
| `Evaluation` | Enum |  | Değerlendirme (0 boş, 1 Çok olumlu, 2 Olumlu, 3 Nötr, 4 Olumsuz, 5 Çok olumsuz) | 16 |
| `Campaign Target` | Boolean |  | Kampanya hedefi | 17 |
| `Contact Company Name` | Text | 100 | İlgili kişinin şirketi; FlowField, SQL'de yok, kaynağı Contact | 18 |
| `Language Code` | Code | 10 | Dil kodu | 19 |
| `Description` | Text | 100 | Açıklama | 22 |
| `Date` | Date |  | Tarih | 23 |
| `Time of Interaction` | Time |  | Etkileşim saati | 24 |
| `Attempt Failed` | Boolean |  | Ulaşılamadı | 25 |
| `To-do No.` | Code | 20 | Görev numarası | 26 |
| `Contact Company No.` | Code | 20 | İlgili kişinin şirket numarası | 27 |
| `Campaign Entry No.` | Integer |  | Kampanya hareketi numarası | 28 |
| `Interaction Group Code` | Code | 10 | Etkileşim grubu kodu | 29 |
| `Document Type` | Enum |  | Belge türü | 31 |
| `Document No.` | Code | 20 | Belge numarası | 32 |
| `Send Word Doc. As Attmt.` | Boolean |  | Word belgesini ek olarak gönder | 33 |
| `Contact Via` | Text | 80 | İletişim yolu | 34 |
| `Version No.` | Integer |  | Sürüm numarası | 35 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 36 |
| `Subject` | Text | 100 | Konu | 37 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 44 |
| `Contact Phone No.` | Text | 30 | İlgili kişinin telefonu; FlowField, SQL'de yok, kaynağı Contact | 50 |
| `Contact Mobile Phone No.` | Text | 30 | İlgili kişinin cep telefonu; FlowField, SQL'de yok, kaynağı Contact | 51 |
| `Contact Email` | Text | 80 | İlgili kişinin e-postası; FlowField, SQL'de yok, kaynağı Contact | 52 |
| `Word Template Code` | Code | 30 | Word şablonu kodu | 53 |
| `Merged` | Boolean |  | Birleştirildi | 54 |
| `Wizard Step` | Enum |  | Sihirbaz adımı | 9501 |
| `Wizard Contact Name` | Text | 100 | Sihirbaz: ilgili kişi adı | 9502 |
| `Opportunity Description` | Text | 100 | Fırsat açıklaması | 9503 |
| `Campaign Description` | Text | 100 | Kampanya açıklaması | 9504 |
| `Interaction Successful` | Boolean |  | Etkileşim başarılı | 9505 |
| `Dial Contact` | Boolean |  | Kişiyi ara | 9506 |
| `Mail Contact` | Boolean |  | Kişiye posta gönder | 9507 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Segment No.` | [`Segment Header`](#segment-header) | No. ile eşleşir |
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Campaign No.` | [`Campaign`](#campaign) | No. ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Attachment No.` | [`Attachment`](#attachment) | No. ile eşleşir |
| `Contact Alt. Address Code` | [`Contact Alt. Address`](#contact-alt-address) | Code ile eşleşir; Contact No. = Contact No. |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `To-do No.` | [`To-do`](#to-do) | No. ile eşleşir |
| `Contact Company No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Campaign Entry No.` | [`Campaign Entry`](#campaign-entry) | Entry No. ile eşleşir |
| `Interaction Group Code` | [`Interaction Group`](#interaction-group) | Code ile eşleşir |
| `Opportunity No.` | [`Opportunity`](#opportunity) | No. ile eşleşir |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Code ile eşleşir |

## To-do

Görevler

> Tablo numarası 5080. SQL adı: Business Central'da `[ŞİRKET ADI$To-do$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$To-do]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Team Code` | Code | 10 | Ekip kodu | 2 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 3 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 4 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 5 |
| `Opportunity No.` | Code | 20 | Fırsat numarası | 6 |
| `Segment No.` | Code | 20 | Segment numarası | 7 |
| `Type` | Enum |  | Tür (0 boş, 1 Toplantı, 2 Telefon görüşmesi) | 8 |
| `Date` | Date |  | Tarih | 9 |
| `Status` | Enum |  | Durum (0 Başlamadı, 1 Sürüyor, 2 Tamamlandı, 3 Bekliyor, 4 Ertelendi) | 10 |
| `Priority` | Option |  | Öncelik (0 Düşük, 1 Normal, 2 Yüksek) | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Closed` | Boolean |  | Kapandı | 13 |
| `Date Closed` | Date |  | Kapanış tarihi | 14 |
| `No. Series` | Code | 20 | Numara serisi | 15 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Rlshp. Mgt. Comment Line | 16 |
| `Canceled` | Boolean |  | İptal edildi | 17 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 18 |
| `Team Name` | Text | 50 | Ekip adı; FlowField, SQL'de yok, kaynağı Team | 19 |
| `Salesperson Name` | Text | 50 | Satış temsilcisi adı; FlowField, SQL'de yok, kaynağı Salesperson/Purchaser | 20 |
| `Campaign Description` | Text | 100 | Kampanya açıklaması; FlowField, SQL'de yok, kaynağı Campaign | 21 |
| `Contact Company No.` | Code | 20 | İlgili kişinin şirket numarası | 22 |
| `Contact Company Name` | Text | 100 | İlgili kişinin şirketi; FlowField, SQL'de yok, kaynağı Contact | 23 |
| `Recurring` | Boolean |  | Yinelenen | 24 |
| `Recurring Date Interval` | DateFormula |  | Yineleme aralığı | 25 |
| `Calc. Due Date From` | Option |  | Vadenin hesaplandığı tarih (0 boş, 1 Vade tarihi, 2 Kapanış tarihi) | 26 |
| `Opportunity Description` | Text | 100 | Fırsat açıklaması; FlowField, SQL'de yok, kaynağı Opportunity | 27 |
| `Start Time` | Time |  | Başlangıç saati | 28 |
| `Duration` | Duration |  | Süre | 29 |
| `Opportunity Entry No.` | Integer |  | Fırsat hareketi numarası | 31 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 32 |
| `Last Time Modified` | Time |  | Son değişiklik saati | 33 |
| `All Day Event` | Boolean |  | Tüm gün süren etkinlik | 34 |
| `Location` | Text | 100 | Lokasyon | 35 |
| `Organizer To-do No.` | Code | 20 | Düzenleyicinin görev numarası | 36 |
| `Interaction Template Code` | Code | 10 | Etkileşim şablonu kodu | 37 |
| `Language Code` | Code | 10 | Dil kodu | 38 |
| `Attachment No.` | Integer |  | Ek numarası | 39 |
| `Subject` | Text | 100 | Konu | 40 |
| `Unit Cost (LCY)` | Decimal |  | Birim maliyet, yerel para biriminde | 41 |
| `Unit Duration (Min.)` | Decimal |  | Birim süre (dakika) | 42 |
| `No. of Attendees` | Integer |  | Katılımcı sayısı; FlowField, SQL'de yok, kaynağı Attendee | 43 |
| `Attendees Accepted No.` | Integer |  | Kabul eden katılımcı sayısı; FlowField, SQL'de yok, kaynağı Attendee | 44 |
| `System To-do Type` | Option |  | Sistem görev türü (0 Düzenleyici, 1 Katılımcı satış temsilcisi, 2 Katılımcı kişi, 3 Ekip) | 45 |
| `Completed By` | Code | 20 | Tamamlayan | 46 |
| `Ending Date` | Date |  | Bitiş tarihi | 47 |
| `Ending Time` | Time |  | Bitiş saati | 48 |
| `Wizard Step` | Option |  | Sihirbaz adımı | 9501 |
| `Team To-do` | Boolean |  | Ekip görevi | 9504 |
| `Send on finish` | Boolean |  | Bitince gönder | 9505 |
| `Segment Description` | Text | 100 | Segment açıklaması | 9506 |
| `Team Meeting Organizer` | Code | 20 | Ekip toplantısı düzenleyicisi | 9507 |
| `Activity Code` | Code | 10 | Aktivite kodu | 9508 |
| `Wizard Contact Name` | Text | 100 | Sihirbaz: ilgili kişi adı | 9509 |
| `Wizard Campaign Description` | Text | 100 | Sihirbaz: kampanya açıklaması | 9510 |
| `Wizard Opportunity Description` | Text | 100 | Sihirbaz: fırsat açıklaması | 9511 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Team Code` | [`Team`](#team) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Campaign No.` | [`Campaign`](#campaign) | No. ile eşleşir |
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Opportunity No.` | [`Opportunity`](#opportunity) | No. ile eşleşir |
| `Segment No.` | [`Segment Header`](#segment-header) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Contact Company No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Opportunity Entry No.` | [`Opportunity Entry`](#opportunity-entry) | Entry No. ile eşleşir |
| `Organizer To-do No.` | [`To-do`](#to-do) | No. ile eşleşir |
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Completed By` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Activity Code` | [`Activity`](#activity) | Code ile eşleşir |

## Attendee

Toplantı katılımcıları

> Tablo numarası 5199. SQL adı: Business Central'da `[ŞİRKET ADI$Attendee$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Attendee]`.

**Birincil anahtar:** `To-do No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `To-do No.` | Code | 20 | Görev numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Attendance Type` | Option |  | Katılım türü (0 Zorunlu, 1 İsteğe bağlı, 2 Görevi düzenleyen) | 3 |
| `Attendee Type` | Option |  | Katılımcı türü (0 İlgili kişi, 1 Satış temsilcisi) | 4 |
| `Attendee No.` | Code | 20 | Katılımcı numarası | 5 |
| `Attendee Name` | Text | 100 | Katılımcı adı | 6 |
| `Send Invitation` | Boolean |  | Davet gönder | 7 |
| `Invitation Response Type` | Option |  | Davet yanıtı (0 Yok, 1 Kabul edildi, 2 Reddetti, 3 Belirsiz) | 8 |
| `Invitation Sent` | Boolean |  | Davet gönderildi | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `To-do No.` | [`To-do`](#to-do) | No. ile eşleşir |
| `Attendee No.` | [`Contact`](#contact) | No. ile eşleşir; No. = Attendee No.; Attendee Type = Contact iken |
| `Attendee No.` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir; Code = Attendee No.; Attendee Type = Salesperson iken |

## Activity

Aktivite tanımları

> Tablo numarası 5081. SQL adı: Business Central'da `[ŞİRKET ADI$Activity$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Activity]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Activity Step

Aktivite adımları

> Tablo numarası 5082. SQL adı: Business Central'da `[ŞİRKET ADI$Activity Step$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Activity Step]`.

**Birincil anahtar:** `Activity Code`, `Step No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Activity Code` | Code | 10 | Aktivite kodu | 1 |
| `Step No.` | Integer |  | Adım numarası | 2 |
| `Type` | Enum |  | Tür (0 boş, 1 Toplantı, 2 Telefon görüşmesi) | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Priority` | Option |  | Öncelik (0 Düşük, 1 Normal, 2 Yüksek) | 5 |
| `Date Formula` | DateFormula |  | Tarih formülü | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Activity Code` | [`Activity`](#activity) | Code ile eşleşir |

## Team

Satış ekipleri

> Tablo numarası 5083. SQL adı: Business Central'da `[ŞİRKET ADI$Team$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Team]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Next Task Date` | Date |  | Sonraki görev tarihi; FlowField, SQL'de yok, kaynağı To-do | 3 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 4 |
| `Contact Filter` | Code | 20 | İlgili kişi süzgeci; FlowFilter, SQL'de yok | 5 |
| `Contact Company Filter` | Code | 20 | İlgili kişinin şirketi süzgeci; FlowFilter, SQL'de yok | 6 |
| `Task Status Filter` | Enum |  | Görev durumu süzgeci (0 Başlamadı, 1 Sürüyor, 2 Tamamlandı, 3 Bekliyor, 4 Ertelendi); FlowFilter, SQL'de yok | 7 |
| `Task Closed Filter` | Boolean |  | Görev kapandı süzgeci; FlowFilter, SQL'de yok | 8 |
| `Priority Filter` | Option |  | Öncelik süzgeci (0 Düşük, 1 Normal, 2 Yüksek); FlowFilter, SQL'de yok | 9 |
| `Salesperson Filter` | Code | 20 | Satış temsilcisi süzgeci; FlowFilter, SQL'de yok | 11 |
| `Campaign Filter` | Code | 20 | Kampanya süzgeci; FlowFilter, SQL'de yok | 12 |
| `Task Entry Exists` | Boolean |  | Görev kaydı var; FlowField, SQL'de yok, kaynağı To-do | 13 |

## Team Salesperson

Ekiplerin temsilcileri

> Tablo numarası 5084. SQL adı: Business Central'da `[ŞİRKET ADI$Team Salesperson$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Team Salesperson]`.

**Birincil anahtar:** `Team Code`, `Salesperson Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Team Code` | Code | 10 | Ekip kodu | 1 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 2 |
| `Team Name` | Text | 50 | Ekip adı; FlowField, SQL'de yok, kaynağı Team | 3 |
| `Salesperson Name` | Text | 50 | Satış temsilcisi adı; FlowField, SQL'de yok, kaynağı Salesperson/Purchaser | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Team Code` | [`Team`](#team) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |

## Salesperson/Purchaser

Satış ve satınalma temsilcileri

> Tablo numarası 13. SQL adı: Business Central'da `[ŞİRKET ADI$Salesperson_Purchaser$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Salesperson_Purchaser]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Commission %` | Decimal |  | Komisyon (%) | 3 |
| `Image` | Media |  | Resim (medya) | 140 |
| `Privacy Blocked` | Boolean |  | Gizlilik nedeniyle bloke | 150 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 5050 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 5051 |
| `E-Mail` | Text | 80 | E-posta | 5052 |
| `Phone No.` | Text | 30 | Telefon | 5053 |
| `Next Task Date` | Date |  | Sonraki görev tarihi; FlowField, SQL'de yok, kaynağı To-do | 5054 |
| `No. of Opportunities` | Integer |  | Fırsat sayısı; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5055 |
| `Estimated Value (LCY)` | Decimal |  | Tahmini değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5056 |
| `Calcd. Current Value (LCY)` | Decimal |  | Hesaplanan güncel değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5057 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 5058 |
| `No. of Interactions` | Integer |  | Etkileşim sayısı; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 5059 |
| `Cost (LCY)` | Decimal |  | Maliyet, yerel para biriminde; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 5060 |
| `Duration (Min.)` | Decimal |  | Süre (dakika); FlowField, SQL'de yok, kaynağı Interaction Log Entry | 5061 |
| `Job Title` | Text | 30 | Görev unvanı | 5062 |
| `Action Taken Filter` | Enum |  | Yapılan işlem süzgeci (0 boş, 1 Sonraki, 2 Önceki, 3 Güncellendi, 4 Atlandı, 5 Kazanıldı, 6 Kaybedildi); FlowFilter, SQL'de yok | 5063 |
| `Sales Cycle Filter` | Code | 10 | Satış döngüsü süzgeci; FlowFilter, SQL'de yok | 5064 |
| `Sales Cycle Stage Filter` | Integer |  | Satış döngüsü aşaması süzgeci; FlowFilter, SQL'de yok | 5065 |
| `Probability % Filter` | Decimal |  | Olasılık (%) süzgeci; FlowFilter, SQL'de yok | 5066 |
| `Completed % Filter` | Decimal |  | Tamamlanma (%) süzgeci; FlowFilter, SQL'de yok | 5067 |
| `Avg. Estimated Value (LCY)` | Decimal |  | Ortalama tahmini değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5068 |
| `Avg.Calcd. Current Value (LCY)` | Decimal |  | Ortalama hesaplanan güncel değer, yerel para biriminde; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5069 |
| `Contact Filter` | Code | 20 | İlgili kişi süzgeci; FlowFilter, SQL'de yok | 5070 |
| `Contact Company Filter` | Code | 20 | İlgili kişinin şirketi süzgeci; FlowFilter, SQL'de yok | 5071 |
| `Campaign Filter` | Code | 20 | Kampanya süzgeci; FlowFilter, SQL'de yok | 5072 |
| `Estimated Value Filter` | Decimal |  | Tahmini değer süzgeci; FlowFilter, SQL'de yok | 5073 |
| `Calcd. Current Value Filter` | Decimal |  | Hesaplanan güncel değer süzgeci; FlowFilter, SQL'de yok | 5074 |
| `Chances of Success % Filter` | Decimal |  | Başarı olasılığı (%) süzgeci; FlowFilter, SQL'de yok | 5075 |
| `Task Status Filter` | Enum |  | Görev durumu süzgeci (0 Başlamadı, 1 Sürüyor, 2 Tamamlandı, 3 Bekliyor, 4 Ertelendi); FlowFilter, SQL'de yok | 5076 |
| `Closed Task Filter` | Boolean |  | Kapanan görev süzgeci; FlowFilter, SQL'de yok | 5077 |
| `Priority Filter` | Option |  | Öncelik süzgeci (0 Düşük, 1 Normal, 2 Yüksek); FlowFilter, SQL'de yok | 5078 |
| `Team Filter` | Code | 10 | Ekip süzgeci; FlowFilter, SQL'de yok | 5079 |
| `Opportunity Entry Exists` | Boolean |  | Fırsat kaydı var; FlowField, SQL'de yok, kaynağı Opportunity Entry | 5082 |
| `Task Entry Exists` | Boolean |  | Görev kaydı var; FlowField, SQL'de yok, kaynağı To-do | 5083 |
| `Close Opportunity Filter` | Code | 10 | Fırsat kapatma kodu süzgeci; FlowFilter, SQL'de yok | 5084 |
| `Search E-Mail` | Code | 80 | Aramada kullanılan e-posta | 5085 |
| `E-Mail 2` | Text | 80 | İkinci e-posta | 5086 |
| `Blocked` | Boolean |  | Bloke | 5087 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |

## Rlshp. Mgt. Comment Line

CRM yorumları

> Tablo numarası 5061. SQL adı: Business Central'da `[ŞİRKET ADI$Rlshp_ Mgt_ Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Rlshp_ Mgt_ Comment Line]`.

**Birincil anahtar:** `Table Name`, `No.`, `Sub No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Enum |  | Tablo adı (0 İlgili kişi, 1 Kampanya, 2 Görev, 3 Web kaynağı, 4 Satış döngüsü, 5 Satış döngüsü aşaması, 6 Fırsat) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Sub No.` | Integer |  | Alt numara | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Date` | Date |  | Tarih | 5 |
| `Code` | Code | 10 | Kod | 6 |
| `Comment` | Text | 80 | Yorum | 7 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Contact`](#contact) | No. ile eşleşir; Table Name = Contact iken |
| `No.` | [`Campaign`](#campaign) | No. ile eşleşir; Table Name = Campaign iken |
| `No.` | [`To-do`](#to-do) | No. ile eşleşir; Table Name = To-do iken |
| `No.` | [`Web Source`](#web-source) | Code ile eşleşir; Table Name = Web Source iken |
| `No.` | [`Sales Cycle`](#sales-cycle) | Code ile eşleşir; Table Name = Sales Cycle iken |
| `No.` | [`Sales Cycle Stage`](#sales-cycle-stage) | anahtarla eşleşir; Table Name = Sales Cycle Stage iken |
| `No.` | [`Opportunity`](#opportunity) | No. ile eşleşir; Table Name = Opportunity iken |
| `Sub No.` | [`Sales Cycle Stage`](#sales-cycle-stage) | Stage ile eşleşir; Sales Cycle Code = No.; Table Name = Sales Cycle Stage iken |

## Marketing Setup

Pazarlama kurulumu (tek satır)

> Tablo numarası 5079. SQL adı: Business Central'da `[ŞİRKET ADI$Marketing Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Marketing Setup]`.

> Tablodaki 38 alandan öne çıkan 36 alan listelenir.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Contact Nos.` | Code | 20 | İlgili kişi numara serisi | 2 |
| `Campaign Nos.` | Code | 20 | Kampanya numara serisi | 3 |
| `Segment Nos.` | Code | 20 | Segment numara serisi | 4 |
| `To-do Nos.` | Code | 20 | Görev numara serisi | 5 |
| `Opportunity Nos.` | Code | 20 | Fırsat numara serisi | 6 |
| `Bus. Rel. Code for Customers` | Code | 10 | Müşteriler için iş ilişkisi kodu | 7 |
| `Bus. Rel. Code for Vendors` | Code | 10 | Satıcılar için iş ilişkisi kodu | 8 |
| `Bus. Rel. Code for Bank Accs.` | Code | 10 | Banka hesapları için iş ilişkisi kodu | 9 |
| `Bus. Rel. Code for Employees` | Code | 10 | Çalışanlar için iş ilişkisi kodu | 10 |
| `Inherit Salesperson Code` | Boolean |  | Satış temsilcisi şirketten alınsın | 22 |
| `Inherit Territory Code` | Boolean |  | Satış bölgesi şirketten alınsın | 23 |
| `Inherit Country/Region Code` | Boolean |  | Ülke/bölge şirketten alınsın | 24 |
| `Inherit Language Code` | Boolean |  | Dil şirketten alınsın | 25 |
| `Inherit Address Details` | Boolean |  | Adres şirketten alınsın | 26 |
| `Inherit Communication Details` | Boolean |  | İletişim bilgileri şirketten alınsın | 27 |
| `Default Salesperson Code` | Code | 20 | Varsayılan satış temsilcisi | 28 |
| `Default Territory Code` | Code | 10 | Varsayılan satış bölgesi | 29 |
| `Default Country/Region Code` | Code | 10 | Varsayılan ülke/bölge | 30 |
| `Default Language Code` | Code | 10 | Varsayılan dil | 31 |
| `Default Format Region` | Text | 80 | Varsayılan sayı ve tarih biçimi bölgesi | 32 |
| `Default Sales Cycle Code` | Code | 10 | Varsayılan satış döngüsü | 33 |
| `Attachment Storage Type` | Enum |  | Ek saklama türü (0 Veritabanında, 1 Dosyada) | 35 |
| `Attachment Storage Location` | Text | 250 | Ek saklama yeri | 36 |
| `Autosearch for Duplicates` | Boolean |  | Yinelenen kişileri kendiliğinden ara | 37 |
| `Search Hit %` | Integer |  | Yinelenme eşiği (%) | 38 |
| `Maintain Dupl. Search Strings` | Boolean |  | Yinelenme arama metinlerini güncel tut | 39 |
| `Mergefield Language ID` | Integer |  | Birleştirme alanlarının dil numarası | 50 |
| `Def. Company Salutation Code` | Code | 10 | Şirketler için varsayılan hitap kodu | 51 |
| `Default Person Salutation Code` | Code | 10 | Kişiler için varsayılan hitap kodu | 52 |
| `Default Correspondence Type` | Enum |  | Varsayılan yazışma türü (0 boş, 1 Kâğıt, 2 E-posta) | 53 |
| `Default To-do Date Calculation` | DateFormula |  | Varsayılan görev tarihi formülü | 67 |
| `WebHook Run Notification As` | Guid |  | Webhook bildirimini çalıştıran kullanıcı | 75 |
| `Cust. Template Company Code` | Code | 10 | Şirketten müşteri oluşturma şablonu | 76 |
| `Cust. Template Person Code` | Code | 10 | Kişiden müşteri oluşturma şablonu | 77 |
| `Inherit Format Region` | Boolean |  | Biçim bölgesi şirketten alınsın | 83 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Campaign Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Segment Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `To-do Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Opportunity Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Bus. Rel. Code for Customers` | [`Business Relation`](#business-relation) | Code ile eşleşir |
| `Bus. Rel. Code for Vendors` | [`Business Relation`](#business-relation) | Code ile eşleşir |
| `Bus. Rel. Code for Bank Accs.` | [`Business Relation`](#business-relation) | Code ile eşleşir |
| `Bus. Rel. Code for Employees` | [`Business Relation`](#business-relation) | Code ile eşleşir |
| `Default Salesperson Code` | [`Salesperson/Purchaser`](#salespersonpurchaser) | Code ile eşleşir |
| `Default Territory Code` | [`Territory`](20-genel.md#territory) | Code ile eşleşir |
| `Default Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Default Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Default Sales Cycle Code` | [`Sales Cycle`](#sales-cycle) | Code ile eşleşir |
| `Def. Company Salutation Code` | [`Salutation`](#salutation) | Code ile eşleşir |
| `Default Person Salutation Code` | [`Salutation`](#salutation) | Code ile eşleşir |

## Contact Alt. Addr. Date Range

İlgili kişinin alternatif adresinin geçerlilik tarihleri

> Tablo numarası 5052. SQL adı: Business Central'da `[ŞİRKET ADI$Contact Alt_ Addr_ Date Range$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact Alt_ Addr_ Date Range]`.

**Birincil anahtar:** `Contact No.`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Contact Alt. Address Code` | Code | 10 | İlgili kişinin alternatif adres kodu | 2 |
| `Starting Date` | Date |  | Başlangıç tarihi | 3 |
| `Ending Date` | Date |  | Bitiş tarihi | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Contact Alt. Address Code` | [`Contact Alt. Address`](#contact-alt-address) | Code ile eşleşir; Contact No. = Contact No. |

## Contact Duplicate

Yinelenme olasılığı bulunan ilgili kişiler

> Tablo numarası 5085. SQL adı: Business Central'da `[ŞİRKET ADI$Contact Duplicate$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Contact Duplicate]`.

**Birincil anahtar:** `Contact No.`, `Duplicate Contact No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact No.` | Code | 20 | İlgili kişi numarası | 1 |
| `Duplicate Contact No.` | Code | 20 | Yinelenen kişinin numarası | 2 |
| `Separate Contacts` | Boolean |  | Ayrı kişiler olarak onaylandı | 3 |
| `No. of Matching Strings` | Integer |  | Eşleşen metin sayısı | 4 |
| `Contact Name` | Text | 100 | İlgili kişi adı; FlowField, SQL'de yok, kaynağı Contact | 5 |
| `Duplicate Contact Name` | Text | 100 | Yinelenen kişinin adı; FlowField, SQL'de yok, kaynağı Contact | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |
| `Duplicate Contact No.` | [`Contact`](#contact) | No. ile eşleşir |

## Cont. Duplicate Search String

Yinelenen kişi aramasında kullanılan metinler

> Tablo numarası 5086. SQL adı: Business Central'da `[ŞİRKET ADI$Cont_ Duplicate Search String$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cont_ Duplicate Search String]`.

**Birincil anahtar:** `Contact Company No.`, `Field No.`, `Part of Field`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Contact Company No.` | Code | 20 | İlgili kişinin şirket numarası | 1 |
| `Field No.` | Integer |  | Alan numarası | 2 |
| `Part of Field` | Enum |  | Alanın kullanılan bölümü (0 İlk, 1 Son) | 3 |
| `Search String` | Text | 10 | Arama metni | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Contact Company No.` | [`Contact`](#contact) | No. ile eşleşir |

## Duplicate Search String Setup

Yinelenen kişi aramasında kullanılacak alanlar

> Tablo numarası 5095. SQL adı: Business Central'da `[ŞİRKET ADI$Duplicate Search String Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Duplicate Search String Setup]`.

**Birincil anahtar:** `Field No.`, `Part of Field`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Field No.` | Integer |  | Alan numarası | 1 |
| `Part of Field` | Enum |  | Alanın kullanılan bölümü (0 İlk, 1 Son) | 2 |
| `Length` | Integer |  | Uzunluk | 3 |
| `Field Name` | Text | 30 | Alan adı | 4 |

## Rating

Profil puanlamasında yanıtların puanları

> Tablo numarası 5111. SQL adı: Business Central'da `[ŞİRKET ADI$Rating$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Rating]`.

**Birincil anahtar:** `Profile Questionnaire Code`, `Profile Questionnaire Line No.`, `Rating Profile Quest. Code`, `Rating Profile Quest. Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Profile Questionnaire Code` | Code | 20 | Profil anketi kodu | 1 |
| `Profile Questionnaire Line No.` | Integer |  | Profil anketi satır numarası | 2 |
| `Rating Profile Quest. Code` | Code | 20 | Puanlanan anketin kodu | 3 |
| `Rating Profile Quest. Line No.` | Integer |  | Puanlanan anketin satır numarası | 4 |
| `Points` | Decimal |  | Puan | 5 |
| `Profile Question Description` | Text | 250 | Sorunun açıklaması; FlowField, SQL'de yok, kaynağı Profile Questionnaire Line | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Profile Questionnaire Code` | [`Profile Questionnaire Header`](#profile-questionnaire-header) | Code ile eşleşir |
| `Profile Questionnaire Line No.` | [`Profile Questionnaire Line`](#profile-questionnaire-line) | Line No. ile eşleşir; Profile Questionnaire Code = Profile Questionnaire Code |
| `Rating Profile Quest. Code` | [`Profile Questionnaire Header`](#profile-questionnaire-header) | Code ile eşleşir |
| `Rating Profile Quest. Line No.` | [`Profile Questionnaire Line`](#profile-questionnaire-line) | Line No. ile eşleşir; Profile Questionnaire Code = Rating Profile Quest. Code |

## Inter. Log Entry Comment Line

Etkileşim kayıtlarının yorumları

> Tablo numarası 5123. SQL adı: Business Central'da `[ŞİRKET ADI$Inter_ Log Entry Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Inter_ Log Entry Comment Line]`.

**Birincil anahtar:** `Entry No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Date` | Date |  | Tarih | 5 |
| `Code` | Code | 10 | Kod | 6 |
| `Comment` | Text | 80 | Yorum | 7 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Entry No.` | [`Interaction Log Entry`](#interaction-log-entry) | Entry No. ile eşleşir |

## Interaction Tmpl. Language

Etkileşim şablonunun dile göre ekleri

> Tablo numarası 5103. SQL adı: Business Central'da `[ŞİRKET ADI$Interaction Tmpl_ Language$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Interaction Tmpl_ Language]`.

**Birincil anahtar:** `Interaction Template Code`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Interaction Template Code` | Code | 10 | Etkileşim şablonu kodu | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Attachment No.` | Integer |  | Ek numarası | 4 |
| `Custom Layout Code` | Code | 20 | Özel düzen kodu | 5 |
| `Custom Layout Description` | Text | 250 | Özel düzen açıklaması; FlowField, SQL'de yok, kaynağı Custom Report Layout | 6 |
| `Word Template Code` | Code | 30 | Word şablonu kodu | 7 |
| `Report Layout Name` | Text | 250 | Rapor düzeni adı | 8 |
| `Report Layout AppID` | Guid |  | Rapor düzeninin uygulama kimliği | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Interaction Template Code` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Custom Layout Code` | [`Custom Report Layout`](20-genel.md#custom-report-layout) | Code ile eşleşir |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Code ile eşleşir; Language Code = Language Code |

## Interaction Template Setup

Belge türüne göre etkileşim şablonları (tek satır)

> Tablo numarası 5122. SQL adı: Business Central'da `[ŞİRKET ADI$Interaction Template Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Interaction Template Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Sales Invoices` | Code | 10 | Satış faturaları şablonu | 2 |
| `Sales Cr. Memo` | Code | 10 | Satış alacak dekontu şablonu | 3 |
| `Sales Ord. Cnfrmn.` | Code | 10 | Satış siparişi onayı şablonu | 4 |
| `Sales Quotes` | Code | 10 | Satış teklifi şablonu | 5 |
| `Purch Invoices` | Code | 10 | Satınalma faturası şablonu | 6 |
| `Purch Cr Memos` | Code | 10 | Satınalma alacak dekontu şablonu | 7 |
| `Purch. Orders` | Code | 10 | Satınalma siparişi şablonu | 8 |
| `Purch. Quotes` | Code | 10 | Satınalma teklifi şablonu | 9 |
| `E-Mails` | Code | 10 | E-posta şablonu | 10 |
| `Cover Sheets` | Code | 10 | Kapak sayfası şablonu | 11 |
| `Outg. Calls` | Code | 10 | Giden arama şablonu | 12 |
| `Sales Blnkt. Ord` | Code | 10 | Çerçeve satış siparişi şablonu | 13 |
| `Serv Ord Post` | Code | 10 | Servis siparişi kaydı şablonu | 14 |
| `Sales Shpt. Note` | Code | 10 | Satış sevkiyatı şablonu | 15 |
| `Sales Statement` | Code | 10 | Müşteri ekstresi şablonu | 16 |
| `Sales Rmdr.` | Code | 10 | İhtar şablonu | 17 |
| `Serv Ord Create` | Code | 10 | Servis siparişi oluşturma şablonu | 18 |
| `Purch Blnkt Ord` | Code | 10 | Çerçeve satınalma siparişi şablonu | 19 |
| `Purch. Rcpt.` | Code | 10 | Mal girişi şablonu | 20 |
| `Sales Return Order` | Code | 10 | Satış iade siparişi için etkileşim şablonu | 21 |
| `Sales Return Receipt` | Code | 10 | Satış iade girişi için etkileşim şablonu | 22 |
| `Sales Finance Charge Memo` | Code | 10 | Gecikme faizi belgesi şablonu | 23 |
| `Purch. Return Shipment` | Code | 10 | Satınalma iade sevkiyatı | 24 |
| `Purch. Return Ord. Cnfrmn.` | Code | 10 | Satınalma iade siparişi onayı | 25 |
| `Service Contract` | Code | 10 | Servis sözleşmesi | 27 |
| `Service Contract Quote` | Code | 10 | Servis sözleşmesi teklifi | 28 |
| `Service Quote` | Code | 10 | Servis teklifi için etkileşim şablonu | 29 |
| `Meeting Invitation` | Code | 10 | Toplantı daveti şablonu | 30 |
| `E-Mail Draft` | Code | 10 | E-posta taslağı şablonu | 35 |
| `Sales Draft Invoices` | Code | 10 | Taslak satış faturası şablonu | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Sales Invoices` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Cr. Memo` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Ord. Cnfrmn.` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Quotes` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Purch Invoices` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Purch Cr Memos` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Purch. Orders` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Purch. Quotes` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `E-Mails` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Cover Sheets` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Outg. Calls` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Blnkt. Ord` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Serv Ord Post` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Shpt. Note` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Statement` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Rmdr.` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Serv Ord Create` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Purch Blnkt Ord` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Purch. Rcpt.` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Return Order` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Return Receipt` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Finance Charge Memo` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Purch. Return Shipment` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Purch. Return Ord. Cnfrmn.` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Service Contract` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Service Contract Quote` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Service Quote` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Meeting Invitation` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `E-Mail Draft` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |
| `Sales Draft Invoices` | [`Interaction Template`](#interaction-template) | Code ile eşleşir |

## Segment Criteria Line

Segmenti oluşturan ölçütler

> Tablo numarası 5097. SQL adı: Business Central'da `[ŞİRKET ADI$Segment Criteria Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Segment Criteria Line]`.

**Birincil anahtar:** `Segment No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Segment No.` | Code | 20 | Segment numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Option |  | Tür (0 İşlem, 1 Süzgeç) | 3 |
| `Action` | Enum |  | Eylem (0 boş, 1 Kişi ekle, 2 Kişi çıkar (azalt), 3 Kişi çıkar (daralt)) | 4 |
| `Table No.` | Integer |  | Tablo numarası | 5 |
| `Table View` | Text | 2048 | Uygulanan tablo süzgeci | 6 |
| `Allow Existing Contacts` | Boolean |  | Var olan kişilere izin ver | 8 |
| `Expand Contact` | Boolean |  | Kişileri de dahil et | 9 |
| `Allow Company with Persons` | Boolean |  | Kişisi olan şirkete izin ver | 10 |
| `Ignore Exclusion` | Boolean |  | Segment dışı işaretini yok say | 11 |
| `Entire Companies` | Boolean |  | Şirketi bütün kişileriyle al | 12 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 13 |
| `No. of Filters` | Integer |  | Süzgeç sayısı | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Segment No.` | [`Segment Header`](#segment-header) | No. ile eşleşir |

## Saved Segment Criteria

Kaydedilmiş segment ölçütleri

> Tablo numarası 5098. SQL adı: Business Central'da `[ŞİRKET ADI$Saved Segment Criteria$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Saved Segment Criteria]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `User ID` | Code | 50 | Kullanıcı | 4 |
| `No. of Actions` | Integer |  | Eylem sayısı; FlowField, SQL'de yok, kaynağı Saved Segment Criteria Line | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Saved Segment Criteria Line

Kaydedilmiş segment ölçütünün satırları

> Tablo numarası 5099. SQL adı: Business Central'da `[ŞİRKET ADI$Saved Segment Criteria Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Saved Segment Criteria Line]`.

**Birincil anahtar:** `Segment Criteria Code`, `Line No.`, `Action`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Segment Criteria Code` | Code | 10 | Segment ölçütü kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Type` | Option |  | Tür (0 İşlem, 1 Süzgeç) | 3 |
| `Action` | Enum |  | Eylem (0 boş, 1 Kişi ekle, 2 Kişi çıkar (azalt), 3 Kişi çıkar (daralt)) | 4 |
| `Table No.` | Integer |  | Tablo numarası | 5 |
| `Table View` | Text | 2048 | Uygulanan tablo süzgeci | 6 |
| `Allow Existing Contacts` | Boolean |  | Var olan kişilere izin ver | 8 |
| `Expand Contact` | Boolean |  | Kişileri de dahil et | 9 |
| `Allow Company with Persons` | Boolean |  | Kişisi olan şirkete izin ver | 10 |
| `Ignore Exclusion` | Boolean |  | Segment dışı işaretini yok say | 11 |
| `Entire Companies` | Boolean |  | Şirketi bütün kişileriyle al | 12 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 13 |
| `No. of Filters` | Integer |  | Süzgeç sayısı | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Segment Criteria Code` | [`Saved Segment Criteria`](#saved-segment-criteria) | Code ile eşleşir |

## Segment Interaction Language

Segment etkileşiminin dile göre ekleri

> Tablo numarası 5104. SQL adı: Business Central'da `[ŞİRKET ADI$Segment Interaction Language$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Segment Interaction Language]`.

**Birincil anahtar:** `Segment No.`, `Segment Line No.`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Segment No.` | Code | 20 | Segment numarası | 1 |
| `Segment Line No.` | Integer |  | Segment satır numarası | 2 |
| `Language Code` | Code | 10 | Dil kodu | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Attachment No.` | Integer |  | Ek numarası | 5 |
| `Subject` | Text | 100 | Konu | 6 |
| `Word Template Code` | Code | 30 | Word şablonu kodu | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Segment No.` | [`Segment Header`](#segment-header) | No. ile eşleşir |
| `Segment Line No.` | [`Segment Line`](#segment-line) | Line No. ile eşleşir; Segment No. = Segment No. |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Word Template Code` | [`Word Template`](21-sistem.md#word-template) | Code ile eşleşir |

## Segment History

Segmente ekleme ve çıkarma geçmişi

> Tablo numarası 5078. SQL adı: Business Central'da `[ŞİRKET ADI$Segment History$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Segment History]`.

**Birincil anahtar:** `Segment No.`, `Segment Action No.`, `Segment Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Segment No.` | Code | 20 | Segment numarası | 1 |
| `Segment Action No.` | Integer |  | Segment işlem numarası | 2 |
| `Segment Line No.` | Integer |  | Segment satır numarası | 3 |
| `Contact No.` | Code | 20 | İlgili kişi numarası | 4 |
| `Action Taken` | Option |  | Yapılan işlem (0 Ekleme, 1 Silme) | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Segment No.` | [`Segment Header`](#segment-header) | No. ile eşleşir |
| `Contact No.` | [`Contact`](#contact) | No. ile eşleşir |

## Logged Segment

Etkileşim olarak kaydedilen segmentler

> Tablo numarası 5075. SQL adı: Business Central'da `[ŞİRKET ADI$Logged Segment$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Logged Segment]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Segment No.` | Code | 20 | Segment numarası | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `No. of Interactions` | Integer |  | Etkileşim sayısı; FlowField, SQL'de yok, kaynağı Interaction Log Entry | 4 |
| `No. of Campaign Entries` | Integer |  | Kampanya hareketi sayısı; FlowField, SQL'de yok, kaynağı Campaign Entry | 5 |
| `Creation Date` | Date |  | Oluşturma tarihi | 6 |
| `User ID` | Code | 50 | Kullanıcı | 7 |
| `Canceled` | Boolean |  | İptal edildi | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## To-do Interaction Language

Görevin dile göre ekleri

> Tablo numarası 5196. SQL adı: Business Central'da `[ŞİRKET ADI$To-do Interaction Language$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$To-do Interaction Language]`.

**Birincil anahtar:** `To-do No.`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `To-do No.` | Code | 20 | Görev numarası | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Attachment No.` | Integer |  | Ek numarası | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `To-do No.` | [`To-do`](#to-do) | No. ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Attachment No.` | [`Attachment`](#attachment) | No. ile eşleşir |
