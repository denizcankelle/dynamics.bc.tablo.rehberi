# Platform (Sistem) Tabloları Modülü

[← Ana sayfa](../README.md) · 23 tablo

Bu tablolar programın kodunda değil, Business Central platformundadır (numaraları 2000000000 ve üstü). Alanlar Microsoft Learn başvuru sayfalarından alındı; orada alan numarası ve anahtar yazmadığı için numara sütunu boştur. `*` işaretli bilgiler o sayfalarda doğrulanamadı.

| Tablo | Açıklama | Alan |
|---|---|---|
| [`User`](#user) | Kullanıcılar | 12 |
| [`Company`](#company) | Şirketler | 5 |
| [`Access Control`](#access-control) | Kullanıcılara verilen yetki kümeleri | 8 |
| [`Tenant Permission Set`](#tenant-permission-set) | Kullanıcıların veya kiracının tanımladığı yetki kümeleri | 4 |
| [`Tenant Permission`](#tenant-permission) | Tanımlanan yetki kümelerinin nesne bazında izinleri | 13 |
| [`Tenant Permission Set Rel.`](#tenant-permission-set-rel) | Yetki kümesinin içerdiği öbür yetki kümeleri | 6 |
| [`Active Session`](#active-session) | Şu an açık oturumlar | 11 |
| [`Session Event`](#session-event) | Oturum açma ve kapama geçmişi | 11 |
| [`Scheduled Task`](#scheduled-task) | Zamanlanmış arka plan görevleri | 18 |
| [`Record Link`](#record-link) | Kayıtlara eklenen bağlantılar ve notlar | 14 |
| [`Tenant Media`](#tenant-media) | Media ve MediaSet alanlarındaki resim ve dosyaların içeriği | 12 |
| [`Tenant Web Service`](#tenant-web-service) | Yayımlanan web servisleri (OData ve SOAP) | 6 |
| [`User Personalization`](#user-personalization) | Kullanıcının rolü, dili, bölgesi ve saat dilimi | 18 |
| [`Object Options`](#object-options) | Raporların kaydedilmiş seçenekleri (Kayıtlı Ayarlar) | 9 |
| [`Tenant Report Layout`](#tenant-report-layout) | Kullanıcıların yüklediği rapor düzenleri | 14 |
| [`Permission`](#permission) | Eski biçim yetki kümelerinin nesne izinleri | 12 |
| [`Metadata Permission Set`](#metadata-permission-set) | Uzantıların getirdiği yetki kümeleri | 4 |
| [`Aggregate Permission Set`](#aggregate-permission-set) | Bütün yetki kümeleri (sistem ve kiracı birlikte) | 5 |
| [`AllObjWithCaption`](#allobjwithcaption) | Programdaki bütün nesneler ve görünen adları | 9 |
| [`Field`](#field) | Bütün tabloların alanları | 24 |
| [`Table Metadata`](#table-metadata) | Bütün tablolar ve özellikleri | 23 |
| [`Tenant Media Set`](#tenant-media-set) | MediaSet alanlarının içerdiği resimler | 4 |
| [`All Profile`](#all-profile) | Bütün profiller (roller) | 17 |

## User

Kullanıcılar

> Tablo numarası 2000000120. SQL adı: `[User]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

> Başka tablolardaki kullanıcı alanları çoğunlukla `User Name` değerini, `$systemCreatedBy` ve `$systemModifiedBy` sütunları `User Security ID` değerini taşır.

**Birincil anahtar:** `User Security ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User Security ID` | Guid |  | Kullanıcının güvenlik numarası (GUID) |  |
| `User Name` | Code | 50 | Kullanıcı adı |  |
| `Full Name` | Text | 80 | Tam adı |  |
| `State` | Option |  | Durum (0 Etkin, 1 Kapalı) * |  |
| `Expiry Date` | DateTime |  | Hesabın geçerlilik sonu |  |
| `Windows Security ID` | Text | 119 | Windows güvenlik numarası (SID) |  |
| `Change Password` | Boolean |  | Sonraki girişte parola değiştirilsin |  |
| `License Type` | Option |  | Lisans türü |  |
| `Authentication Email` | Text | 250 | Oturum açılan Microsoft Entra hesabının e-postası |  |
| `Contact Email` | Text | 250 | İletişim e-postası |  |
| `Exchange Identifier` | Text | 250 | Exchange kimliği |  |
| `Application ID` | Guid |  | Uygulama kullanıcısıysa Microsoft Entra uygulama kimliği |  |

## Company

Şirketler

> Tablo numarası 2000000006. SQL adı: `[Company]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

> SQL tablo adlarının başındaki şirket adı `Name` alanından gelir

>  özel karakterler `_` olur.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Text | 30 | Şirket adı |  |
| `Evaluation Company` | Boolean |  | Deneme (tanıtım) şirketi mi |  |
| `Display Name` | Text | 250 | Görünen ad |  |
| `Id` | Guid |  | Şirket kimliği (GUID) |  |
| `Business Profile Id` | Text | 250 | İşletme profili kimliği |  |

## Access Control

Kullanıcılara verilen yetki kümeleri

> Tablo numarası 2000000053. SQL adı: `[Access Control]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

**Birincil anahtar:** `User Security ID`, `Role ID`, `Company Name`, `Scope`, `App ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User Security ID` | Guid |  | Kullanıcının güvenlik numarası (GUID) |  |
| `Role ID` | Code | 20 | Yetki kümesi kodu |  |
| `Company Name` | Text | 30 | Yetkinin geçerli olduğu şirket (boş: bütün şirketler) |  |
| `User Name` | Code | 50 | Kullanıcı adı; hesaplanan alan olabilir, SQL'de sütunu bulunmayabilir * |  |
| `Role Name` | Text | 30 | Yetki kümesi adı; hesaplanan alan olabilir, SQL'de sütunu bulunmayabilir * |  |
| `Scope` | Option |  | Kapsam (0 Sistem, 1 Kiracı) * |  |
| `App ID` | Guid |  | Yetki kümesini getiren uzantının kimliği |  |
| `App Name` | Text | 250 | Uzantı adı; hesaplanan alan olabilir, SQL'de sütunu bulunmayabilir * |  |

## Tenant Permission Set

Kullanıcıların veya kiracının tanımladığı yetki kümeleri

> Tablo numarası 2000000165. SQL adı: `[Tenant Permission Set]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

**Birincil anahtar:** `App ID`, `Role ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `App ID` | Guid |  | Uzantı kimliği |  |
| `Role ID` | Code | 20 | Yetki kümesi kodu |  |
| `Name` | Text | 30 | Ad |  |
| `Assignable` | Boolean |  | Kullanıcıya atanabilir |  |

## Tenant Permission

Tanımlanan yetki kümelerinin nesne bazında izinleri

> Tablo numarası 2000000166. SQL adı: `[Tenant Permission]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

**Birincil anahtar:** `App ID`, `Role ID`, `Object Type`, `Object ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `App ID` | Guid |  | Uzantı kimliği |  |
| `Role ID` | Code | 20 | Yetki kümesi kodu |  |
| `Role Name` | Text | 30 | Yetki kümesi adı; hesaplanan alan olabilir, SQL'de sütunu bulunmayabilir * |  |
| `Object Type` | Option |  | İzin verilen nesne türü |  |
| `Object ID` | Integer |  | Nesne numarası (0: o türün hepsi) |  |
| `Object Name` | Text | 249 | Nesne adı; hesaplanan alan olabilir, SQL'de sütunu bulunmayabilir * |  |
| `Read Permission` | Option |  | Okuma izni |  |
| `Insert Permission` | Option |  | Ekleme izni |  |
| `Modify Permission` | Option |  | Değiştirme izni |  |
| `Delete Permission` | Option |  | Silme izni |  |
| `Execute Permission` | Option |  | Çalıştırma izni |  |
| `Security Filter` | TableFilter |  | Kayıt düzeyinde güvenlik süzgeci |  |
| `Type` | Option |  | İzin satırının türü (dahil etme veya dışarıda bırakma) * |  |

## Tenant Permission Set Rel.

Yetki kümesinin içerdiği öbür yetki kümeleri

> Tablo numarası 2000000253. SQL adı: `[Tenant Permission Set Rel_]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

**Birincil anahtar:** `App ID`, `Role ID`, `Related App ID`, `Related Role ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `App ID` | Guid |  | Uzantı kimliği |  |
| `Role ID` | Code | 30 | Yetki kümesi kodu |  |
| `Related App ID` | Guid |  | Bağlı yetki kümesinin uzantı kimliği |  |
| `Related Role ID` | Code | 30 | Bağlı yetki kümesinin kodu |  |
| `Type` | Option |  | İlişki türü (dahil etme veya dışarıda bırakma) * |  |
| `Related Scope` | Option |  | Bağlı yetki kümesinin kapsamı |  |

## Active Session

Şu an açık oturumlar

> Tablo numarası 2000000110. SQL adı: `[Active Session]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

**Birincil anahtar:** `Server Instance ID`, `Session ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User SID` | Guid |  | Kullanıcının güvenlik numarası (GUID) |  |
| `Server Instance ID` | Integer |  | Sunucu örneği numarası |  |
| `Session ID` | Integer |  | Oturum numarası |  |
| `Server Instance Name` | Text | 250 | Sunucu örneğinin adı |  |
| `Server Computer Name` | Text | 250 | Sunucu bilgisayarının adı |  |
| `User ID` | Text | 132 | Kullanıcı |  |
| `Client Type` | Option |  | İstemci türü |  |
| `Client Computer Name` | Text | 250 | İstemci bilgisayarının adı |  |
| `Login Datetime` | DateTime |  | Oturum açma zamanı |  |
| `Database Name` | Text | 250 | Veritabanı adı |  |
| `Session Unique ID` | Guid |  | Oturumun benzersiz kimliği |  |

## Session Event

Oturum açma ve kapama geçmişi

> Tablo numarası 2000000111. SQL adı: `[Session Event]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

**Birincil anahtar:** Kaynaklarda doğrulanamadı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User SID` | Guid |  | Kullanıcının güvenlik numarası (GUID) |  |
| `Server Instance ID` | Integer |  | Sunucu örneği numarası |  |
| `Session ID` | Integer |  | Oturum numarası |  |
| `Event Type` | Option |  | Olay türü (0 Oturum açma, 1 Oturum kapama, 2 Başlatma, 3 Durdurma, 4 Kapatma) |  |
| `Event Datetime` | DateTime |  | Olay zamanı |  |
| `Client Type` | Option |  | İstemci türü |  |
| `Database Name` | Text | 250 | Veritabanı adı |  |
| `Client Computer Name` | Text | 250 | İstemci bilgisayarının adı |  |
| `User ID` | Text | 132 | Kullanıcı |  |
| `Comment` | Text | 132 | Açıklama |  |
| `Session Unique ID` | Guid |  | Oturumun benzersiz kimliği |  |

## Scheduled Task

Zamanlanmış arka plan görevleri

> Tablo numarası 2000000175. SQL adı: `[Scheduled Task]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

> İş kuyruğu (`Job Queue Entry`) işleri bu görevlerle çalışır.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Görev kimliği |  |
| `User ID` | Guid |  | Görevi çalıştıran kullanıcının güvenlik numarası (GUID) |  |
| `User Name` | Text | 50 | Kullanıcı adı |  |
| `User Language ID` | Integer |  | Kullanıcının dil numarası |  |
| `User Format ID` | Integer |  | Kullanıcının bölge biçimi numarası |  |
| `User Time Zone` | Text | 32 | Kullanıcının saat dilimi |  |
| `User App ID` | Text | 20 | Kullanıcı uygulama kimliği |  |
| `Company` | Text | 30 | Görevin çalışacağı şirket |  |
| `Is Ready` | Boolean |  | Çalışmaya hazır |  |
| `Not Before` | DateTime |  | En erken çalışma zamanı |  |
| `Run Codeunit` | Integer |  | Çalıştırılacak codeunit numarası |  |
| `Failure Codeunit` | Integer |  | Hata olursa çalışacak codeunit numarası |  |
| `Record` | RecordId |  | Göreve verilen kaydın RecordID değeri |  |
| `Timeout` | Duration |  | Zaman aşımı |  |
| `Tenant ID` | Text | 128 | Kiracı kimliği |  |
| `Last Error` | Blob |  | Son hata |  |
| `Auth Delegation Related Record` | RecordId |  | Yetki devriyle ilgili kaydın RecordID değeri |  |
| `Auth Delegation Type` | Enum |  | Yetki devri türü |  |

## Record Link

Kayıtlara eklenen bağlantılar ve notlar

> Tablo numarası 2000000068. SQL adı: `[Record Link]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

> Şirketten bağımsız tek tablodur

>  şirketi `Company` alanından süzün.

> Yeni belge ekleri burada değil, `Document Attachment` tablosundadır.

**Birincil anahtar:** `Link ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Link ID` | Integer |  | Bağlantı numarası |  |
| `Record ID` | RecordId |  | Bağlantının eklendiği kaydın RecordID değeri |  |
| `URL1` | Text | 2048 | Bağlantı adresi |  |
| `URL2` | Text | 250 | Bağlantı adresinin devamı |  |
| `URL3` | Text | 250 | Bağlantı adresinin devamı |  |
| `URL4` | Text | 250 | Bağlantı adresinin devamı |  |
| `Description` | Text | 250 | Açıklama |  |
| `Type` | Option |  | Tür (0 Bağlantı, 1 Not) * |  |
| `Note` | Blob |  | Not metni |  |
| `Created` | DateTime |  | Oluşturma zamanı |  |
| `User ID` | Text | 132 | Ekleyen kullanıcı |  |
| `Company` | Text | 30 | Şirket |  |
| `Notify` | Boolean |  | Alıcıya bildir |  |
| `To User ID` | Text | 132 | Notun gönderildiği kullanıcı |  |

## Tenant Media

Media ve MediaSet alanlarındaki resim ve dosyaların içeriği

> Tablo numarası 2000000184. SQL adı: `[Tenant Media]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

> Ana tabloda yalnızca GUID durur

>  Media alanının değeri buradaki `ID` ile eşleşir.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | İçerik kimliği |  |
| `Description` | Text | 250 | Açıklama |  |
| `Content` | Blob |  | Dosya içeriği |  |
| `Mime Type` | Text | 100 | İçerik türü (MIME) |  |
| `Height` | Integer |  | Yükseklik (piksel) |  |
| `Width` | Integer |  | Genişlik (piksel) |  |
| `Company Name` | Text | 30 | Şirket adı |  |
| `Expiration Date` | DateTime |  | Geçerlilik sonu |  |
| `Prohibit Cache` | Boolean |  | Önbelleğe alınmasın |  |
| `File Name` | Text | 250 | Dosya adı |  |
| `Security Token` | Text | 100 | Güvenlik belirteci |  |
| `Creating User` | Text | 50 | Oluşturan kullanıcı |  |

## Tenant Web Service

Yayımlanan web servisleri (OData ve SOAP)

> Tablo numarası 2000000168. SQL adı: `[Tenant Web Service]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

> Hangi sayfa, sorgu ve codeunit'in dışarıya açıldığını gösterir.

**Birincil anahtar:** Kaynaklarda doğrulanamadı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Object Type` | Option |  | Nesne türü (codeunit, sayfa veya sorgu) |  |
| `Object ID` | Integer |  | Nesne numarası |  |
| `Service Name` | Text | 250 | Servis adı (adreste geçen ad) |  |
| `Published` | Boolean |  | Yayımlandı |  |
| `ExcludeFieldsOutsideRepeater` | Boolean |  | Sayfada liste dışındaki alanları dışarıda bırak |  |
| `ExcludeNonEditableFlowFields` | Boolean |  | Değiştirilemeyen FlowField alanlarını dışarıda bırak |  |

## User Personalization

Kullanıcının rolü, dili, bölgesi ve saat dilimi

> Tablo numarası 2000000073. SQL adı: `[User Personalization]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

**Birincil anahtar:** `User SID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User SID` | Guid |  | Kullanıcının güvenlik numarası (GUID) |  |
| `User ID` | Code | 50 | Kullanıcı adı |  |
| `Full Name` | Text | 80 | Tam adı |  |
| `Profile ID` | Code | 30 | Profil (rol) kodu |  |
| `App ID` | Guid |  | Profili getiren uzantının kimliği |  |
| `Scope` | Option |  | Profilin kapsamı (sistem veya kiracı) |  |
| `Language ID` | Integer |  | Dil numarası (Windows LCID) |  |
| `Language Name` | Text | 80 | Dil adı |  |
| `Company` | Text | 30 | Açılışta gelen şirket |  |
| `Debugger Break On Error` | Boolean |  | Hata ayıklayıcı hatada dursun |  |
| `Debugger Break On Rec Changes` | Boolean |  | Hata ayıklayıcı kayıt değişince dursun |  |
| `Debugger Skip System Triggers` | Boolean |  | Hata ayıklayıcı sistem tetikleyicilerini atlasın |  |
| `Locale ID` | Integer |  | Bölge numarası |  |
| `Region` | Text | 80 | Bölge adı |  |
| `Time Zone` | Text | 180 | Saat dilimi |  |
| `License Type` | Option |  | Lisans türü |  |
| `Role` | Text | 100 | Rol adı |  |
| `Emit Version` | Integer |  | Platformun iç sürüm numarası * |  |

## Object Options

Raporların kaydedilmiş seçenekleri (Kayıtlı Ayarlar)

> Tablo numarası 2000000196. SQL adı: `[Object Options]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

**Birincil anahtar:** Kaynaklarda doğrulanamadı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Parameter Name` | Text | 50 | Ayarın adı |  |
| `Object ID` | Integer |  | Nesne numarası |  |
| `Object Type` | Option |  | Nesne türü (rapor, XMLport veya sayfa) |  |
| `Company Name` | Text | 30 | Şirket adı |  |
| `User Name` | Code | 50 | Ayarın sahibi kullanıcı |  |
| `Option Data` | Blob |  | Kaydedilen seçenekler |  |
| `Public Visible` | Boolean |  | Bütün kullanıcılara açık |  |
| `Temporary` | Boolean |  | Geçici |  |
| `Created By` | Code | 50 | Oluşturan kullanıcı |  |

## Tenant Report Layout

Kullanıcıların yüklediği rapor düzenleri

> Tablo numarası 2000000232. SQL adı: `[Tenant Report Layout]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

**Birincil anahtar:** Kaynaklarda doğrulanamadı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Report ID` | Integer |  | Rapor numarası |  |
| `Name` | Text | 250 | Düzenin adı |  |
| `Caption` | Text | 250 | Görünen ad |  |
| `CaptionML` | Text | 250 | Çok dilli görünen ad |  |
| `App ID` | Guid |  | Uzantı kimliği |  |
| `Company Name` | Text | 30 | Düzenin ait olduğu şirket (boş: bütün şirketler) |  |
| `Layout` | Media |  | Düzen dosyası |  |
| `Layout Format` | Option |  | Biçim (RDLC, Word, Excel veya özel) |  |
| `Custom Type` | Guid |  | Özel biçimin kimliği |  |
| `MIME Type` | Text | 255 | İçerik türü (MIME) |  |
| `Description` | Text | 250 | Açıklama |  |
| `IsObsolete` | Boolean |  | Kullanımdan kaldırıldı |  |
| `ExcelLayoutMultipleDataSheets` | Enum |  | Excel düzeninde veri sayfası ayarı |  |
| `Layout Status` | Enum |  | Düzenin durumu |  |

## Permission

Eski biçim yetki kümelerinin nesne izinleri

> Tablo numarası 2000000005. SQL adı: `[Permission]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

> Uygulama veritabanındadır; kurulumda uygulama ve şirket verisi ayrı veritabanlarındaysa orada arayın.

> Microsoft kaldıracağını duyurdu, yerine Expanded Permission kullanılır.

**Birincil anahtar:** `Role ID`, `Object Type`, `Object ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Role ID` | Code | 20 | Yetki kümesi kodu |  |
| `Role Name` | Text | 30 | Yetki kümesi adı; hesaplanan alan olabilir, SQL'de sütunu bulunmayabilir * |  |
| `Object Type` | Option |  | İzin verilen nesne türü |  |
| `Object ID` | Integer |  | Nesne numarası (0: o türün hepsi) |  |
| `Object Name` | Text | 249 | Nesne adı; hesaplanan alan olabilir, SQL'de sütunu bulunmayabilir * |  |
| `Read Permission` | Option |  | Okuma izni |  |
| `Insert Permission` | Option |  | Ekleme izni |  |
| `Modify Permission` | Option |  | Değiştirme izni |  |
| `Delete Permission` | Option |  | Silme izni |  |
| `Execute Permission` | Option |  | Çalıştırma izni |  |
| `Security Filter` | TableFilter |  | Kayıt düzeyinde güvenlik süzgeci |  |
| `AL Object Name` | Text | 30 | AL kodundaki nesne adı |  |

## Metadata Permission Set

Uzantıların getirdiği yetki kümeleri

> Tablo numarası 2000000250. Sanal tablodur: program çalışırken hesaplanır, SQL'de karşılığı yoktur.

**Birincil anahtar:** `App ID`, `Role ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `App ID` | Guid |  | Uzantı kimliği |  |
| `Role ID` | Code | 30 | Yetki kümesi kodu |  |
| `Name` | Text | 30 | Ad |  |
| `Assignable` | Boolean |  | Kullanıcıya atanabilir |  |

## Aggregate Permission Set

Bütün yetki kümeleri (sistem ve kiracı birlikte)

> Tablo numarası 2000000167. Sanal tablodur: program çalışırken hesaplanır, SQL'de karşılığı yoktur.

**Birincil anahtar:** `Scope`, `App ID`, `Role ID` *

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Scope` | Option |  | Kapsam (sistem veya kiracı) |  |
| `App ID` | Guid |  | Uzantı kimliği |  |
| `Role ID` | Code | 20 | Yetki kümesi kodu |  |
| `Name` | Text | 30 | Ad |  |
| `App Name` | Text | 250 | Uzantı adı |  |

## AllObjWithCaption

Programdaki bütün nesneler ve görünen adları

> Tablo numarası 2000000058. Sanal tablodur: program çalışırken hesaplanır, SQL'de karşılığı yoktur.

> Rehberde "tablo adı" yazan FlowField alanlarının çoğu buradan gelir.

**Birincil anahtar:** `Object Type`, `Object ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Object Type` | Option |  | Nesne türü (1 Tablo) * |  |
| `Object ID` | Integer |  | Nesne numarası |  |
| `Object Name` | Text | 30 | Nesne adı |  |
| `Object Caption` | Text | 249 | Görünen ad |  |
| `Object Subtype` | Text | 30 | Nesne alt türü |  |
| `App Package ID` | Guid |  | Uzantı paketinin kimliği |  |
| `App Runtime Package ID` | Guid |  | Uzantının çalışan paket kimliği |  |
| `App ID` | Guid |  | Uzantı kimliği |  |
| `AL Namespace` | Text | 500 | AL ad alanı |  |

## Field

Bütün tabloların alanları

> Tablo numarası 2000000041. Sanal tablodur: program çalışırken hesaplanır, SQL'de karşılığı yoktur.

> Rehberde "alan adı" yazan FlowField alanlarının çoğu buradan gelir.

**Birincil anahtar:** `TableNo`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `TableNo` | Integer |  | Tablo numarası |  |
| `No.` | Integer |  | Alan numarası |  |
| `TableName` | Text | 30 | Tablo adı |  |
| `FieldName` | Text | 30 | Alan adı |  |
| `Type` | Option |  | Veri tipi |  |
| `Len` | Integer |  | Uzunluk |  |
| `Class` | Option |  | Alan sınıfı (normal, FlowField, FlowFilter) |  |
| `Enabled` | Boolean |  | Etkin |  |
| `Type Name` | Text | 30 | Veri tipinin adı |  |
| `ExternalName` | Text | 100 | Dış kaynaktaki alan adı |  |
| `Field Caption` | Text | 80 | Görünen ad |  |
| `RelationTableNo` | Integer |  | İlişkili tablonun numarası |  |
| `RelationFieldNo` | Integer |  | İlişkili alanın numarası |  |
| `SQLDataType` | Option |  | SQL veri tipi ayarı |  |
| `OptionString` | Text | 2047 | Seçenek değerleri (virgülle ayrılmış) |  |
| `ObsoleteState` | Option |  | Kullanımdan kalkma durumu |  |
| `ObsoleteReason` | Text | 248 | Kullanımdan kalkma nedeni |  |
| `DataClassification` | Option |  | Kişisel veri sınıfı |  |
| `IsPartOfPrimaryKey` | Boolean |  | Birincil anahtarda mı |  |
| `App Package ID` | Guid |  | Uzantı paketinin kimliği |  |
| `App Runtime Package ID` | Guid |  | Uzantının çalışan paket kimliği |  |
| `OptimizeForTextSearch` | Boolean |  | Metin aramasına uygun dizinli |  |
| `Access` | Option |  | Erişim düzeyi |  |
| `IsAllowedInCustomizations` | Boolean |  | Özelleştirmede kullanılabilir |  |

## Table Metadata

Bütün tablolar ve özellikleri

> Tablo numarası 2000000136. Sanal tablodur: program çalışırken hesaplanır, SQL'de karşılığı yoktur.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Integer |  | Tablo numarası |  |
| `Name` | Text | 30 | Ad |  |
| `Caption` | Text | 80 | Görünen ad |  |
| `DataPerCompany` | Boolean |  | Şirket bazında mı |  |
| `LookupPageID` | Integer |  | Seçim sayfasının numarası |  |
| `DrillDownPageId` | Integer |  | Ayrıntı sayfasının numarası |  |
| `DataCaptionFields` | Text | 80 | Başlıkta gösterilen alanlar |  |
| `PasteIsValid` | Boolean |  | Kayıt yapıştırılabilir |  |
| `LinkedObject` | Boolean |  | SQL görünümüne veya dış tabloya bağlı |  |
| `DataIsExternal` | Boolean |  | Verisi dış kaynakta |  |
| `TableType` | Option |  | Tablo türü (olağan, geçici, dış kaynak) |  |
| `ExternalName` | Text | 248 | Dış kaynaktaki ad |  |
| `ObsoleteState` | Option |  | Kullanımdan kalkma durumu |  |
| `ObsoleteReason` | Text | 248 | Kullanımdan kalkma nedeni |  |
| `DataClassification` | Option |  | Kişisel veri sınıfı |  |
| `ReplicateData` | Boolean |  | Buluta kopyalanır |  |
| `CompressionType` | Option |  | SQL sıkıştırma türü |  |
| `App ID` | Guid |  | Uzantı kimliği |  |
| `InherentPermissions` | Text | 5 | Herkese verilen izinler |  |
| `InherentEntitlements` | Text | 5 | Lisansla gelen haklar |  |
| `Scope` | Option |  | Kullanılabildiği ortam (bulut veya yerel kurulum) |  |
| `Access` | Option |  | Erişim düzeyi (herkese açık veya iç kullanım) |  |
| `AL Namespace` | Text | 500 | AL ad alanı |  |

## Tenant Media Set

MediaSet alanlarının içerdiği resimler

> Tablo numarası 2000000183. SQL adı: `[Tenant Media Set]`. Platform tablosudur; adında şirket ve uygulama numarası yoktur.

> MediaSet alanındaki GUID buradaki `ID` değeridir

>  resmin kendisi `Tenant Media` tablosundadır.

**Birincil anahtar:** Kaynaklarda doğrulanamadı

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Guid |  | Resim kümesinin kimliği |  |
| `Media ID` | Media |  | Kümedeki resmin kimliği |  |
| `Company Name` | Text | 30 | Şirket adı |  |
| `Media Index` | BigInteger |  | Resmin sırası |  |

## All Profile

Bütün profiller (roller)

> Tablo numarası 2000000178. Sanal tablodur: program çalışırken hesaplanır, SQL'de karşılığı yoktur.

**Birincil anahtar:** `Scope`, `App ID`, `Profile ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Scope` | Option |  | Kapsam (sistem veya kiracı) |  |
| `App ID` | Guid |  | Uzantı kimliği |  |
| `Profile ID` | Code | 30 | Profil (rol) kodu |  |
| `Description` | Text | 2048 | Açıklama |  |
| `Role Center ID` | Integer |  | Rol merkezi (ana sayfa) numarası |  |
| `Default Role Center` | Boolean |  | Varsayılan rol merkezi |  |
| `Use Comments` | Boolean |  | Yorumları kullan |  |
| `Use Notes` | Boolean |  | Notları kullan |  |
| `Use Record Notes` | Boolean |  | Kayıt notlarını kullan |  |
| `Record Notebook` | Text | 250 | Kayıt notlarının not defteri |  |
| `Use Page Notes` | Boolean |  | Sayfa notlarını kullan |  |
| `Page Notebook` | Text | 250 | Sayfa notlarının not defteri |  |
| `Disable Personalization` | Boolean |  | Kişiselleştirme kapalı |  |
| `App Name` | Text | 250 | Uzantı adı |  |
| `Enabled` | Boolean |  | Etkin |  |
| `Caption` | Text | 100 | Görünen ad |  |
| `Promoted` | Boolean |  | Rol seçiminde öne çıkarılır |  |
