# Banka ve Ödeme Modülü

[← Ana sayfa](../README.md) · 34 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Bank Account`](#bank-account) | Banka hesabı kartı (kasa da çoğunlukla burada açılır) | 80 |
| [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Banka hareketleri | 49 |
| [`Bank Account Posting Group`](#bank-account-posting-group) | Banka hesabı muhasebe grupları | 2 |
| [`Check Ledger Entry`](#check-ledger-entry) | Düzenlenen çeklerin hareketleri | 28 |
| [`Bank Acc. Reconciliation`](#bank-acc-reconciliation) | Açık banka mutabakatı başlıkları | 27 |
| [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Açık banka mutabakatı satırları (ekstre satırları) | 35 |
| [`Bank Account Statement`](#bank-account-statement) | Kaydedilmiş banka ekstresi başlıkları | 11 |
| [`Bank Account Statement Line`](#bank-account-statement-line) | Kaydedilmiş banka ekstresi satırları | 16 |
| [`Applied Payment Entry`](#applied-payment-entry) | Ekstre satırının eşleştirildiği hareketler | 18 |
| [`Posted Payment Recon. Hdr`](#posted-payment-recon-hdr) | Kaydedilmiş ödeme mutabakatı başlıkları | 9 |
| [`Posted Payment Recon. Line`](#posted-payment-recon-line) | Kaydedilmiş ödeme mutabakatı satırları | 23 |
| [`Bank Pmt. Appl. Rule`](#bank-pmt-appl-rule) | Otomatik ödeme eşleştirme kuralları | 9 |
| [`Text-to-Account Mapping`](#text-to-account-mapping) | Ekstre metnini hesaba bağlayan eşlemeler | 7 |
| [`Bank Export/Import Setup`](#bank-exportimport-setup) | Banka dosyası içe ve dışa aktarma tanımları | 12 |
| [`Bank Clearing Standard`](#bank-clearing-standard) | Banka takas standartları | 2 |
| [`SWIFT Code`](#swift-code) | SWIFT kodları | 2 |
| [`Payment Method`](#payment-method) | Ödeme yöntemleri (nakit, havale, çek) | 9 |
| [`Payment Method Translation`](#payment-method-translation) | Ödeme yöntemi açıklamalarının çevirileri | 3 |
| [`Payment Registration Setup`](#payment-registration-setup) | Tahsilat kayıt sayfasının kullanıcı ayarları | 7 |
| [`Credit Transfer Register`](#credit-transfer-register) | Havale dosyalarının defteri | 9 |
| [`Credit Transfer Entry`](#credit-transfer-entry) | Havale dosyalarındaki ödemeler | 15 |
| [`Direct Debit Collection`](#direct-debit-collection) | Otomatik tahsilat dosyası başlıkları | 10 |
| [`Direct Debit Collection Entry`](#direct-debit-collection-entry) | Otomatik tahsilat dosyası satırları | 23 |
| [`SEPA Direct Debit Mandate`](#sepa-direct-debit-mandate) | Müşterilerin SEPA otomatik tahsilat talimatları | 13 |
| [`Online Bank Acc. Link`](#online-bank-acc-link) | Banka hesabının çevrimiçi banka hesabıyla bağı | 10 |
| [`Payment Service Setup`](#payment-service-setup) | Belgeye ödeme bağlantısı ekleyen hizmetler | 10 |
| [`Positive Pay Entry`](#positive-pay-entry) | Bankaya çek bildirimi (Positive Pay) gönderimleri | 11 |
| [`Positive Pay Entry Detail`](#positive-pay-entry-detail) | Çek bildirimindeki çekler | 11 |
| [`Bank Pmt. Appl. Settings`](#bank-pmt-appl-settings) | Otomatik ödeme eşleştirme ayarları (tek satır) | 14 |
| [`Payment Matching Details`](#payment-matching-details) | Ödeme eşleştirme önerisinin açıklamaları | 6 |
| [`Pmt. Rec. Applied-to Entry`](#pmt-rec-applied-to-entry) | Ödeme mutabakatında kapatılan hareketler | 7 |
| [`Payment Rec. Related Entry`](#payment-rec-related-entry) | Geri alınacak ödeme mutabakatının ilgili hareketleri | 9 |
| [`Credit Trans Re-export History`](#credit-trans-re-export-history) | Havale dosyasının yeniden oluşturulma geçmişi | 4 |
| [`Payment Jnl. Export Error Text`](#payment-jnl-export-error-text) | Ödeme dosyası oluştururken çıkan hatalar | 8 |

## Bank Account

Banka hesabı kartı (kasa da çoğunlukla burada açılır)

> Tablo numarası 270. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Account]`.

> Bakiye FlowField'dır, `Bank Account Ledger Entry` tablosundaki `Amount` toplanır. Ayrı bir kasa tablosu yoktur.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Banka hesabı numarası | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Search Name` | Code | 100 | Arama adı | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Contact` | Text | 100 | İlgili kişi | 8 |
| `Phone No.` | Text | 30 | Telefon | 9 |
| `Telex No.` | Text | 20 | Teleks | 10 |
| `Bank Account No.` | Text | 30 | Banka hesap numarası | 13 |
| `Transit No.` | Text | 20 | Transit numarası | 14 |
| `Territory Code` | Code | 10 | Satış bölgesi kodu | 15 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 16 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 17 |
| `Chain Name` | Code | 10 | Zincir adı | 18 |
| `Min. Balance` | Decimal |  | En az bakiye | 20 |
| `Bank Acc. Posting Group` | Code | 20 | Banka hesabı muhasebe grubu | 21 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 22 |
| `Language Code` | Code | 10 | Dil kodu | 24 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 25 |
| `Statistics Group` | Integer |  | İstatistik grubu | 26 |
| `Our Contact Code` | Code | 20 | Bizdeki sorumlu kişi kodu | 29 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |
| `Amount` | Decimal |  | Tutar | 37 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 38 |
| `Blocked` | Boolean |  | Bloke | 39 |
| `Last Statement No.` | Code | 20 | Son ekstre numarası | 41 |
| `Last Payment Statement No.` | Code | 20 | Son ödeme ekstresi numarası | 42 |
| `Pmt. Rec. No. Series` | Code | 20 | Ödeme mutabakatı numara serisi | 43 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 54 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 55 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 56 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 57 |
| `Balance` | Decimal |  | Bakiye; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 58 |
| `Balance (LCY)` | Decimal |  | Bakiye, yerel para biriminde; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 59 |
| `Net Change` | Decimal |  | Dönem net değişimi; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 60 |
| `Net Change (LCY)` | Decimal |  | Dönem net değişimi, yerel para biriminde; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 61 |
| `Total on Checks` | Decimal |  | Çeklerin toplamı; FlowField, SQL'de yok, kaynağı Check Ledger Entry | 62 |
| `Use as Default for Currency` | Boolean |  | Bu para birimi için varsayılan | 70 |
| `Fax No.` | Text | 30 | Faks | 84 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 85 |
| `Post Code` | Code | 20 | Posta kodu | 91 |
| `County` | Text | 30 | Bölge/eyalet | 92 |
| `Last Check No.` | Code | 20 | Son çek numarası | 93 |
| `Balance Last Statement` | Decimal |  | Son ekstre bakiyesi | 94 |
| `Balance at Date` | Decimal |  | Tarih itibarıyla bakiye; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 95 |
| `Balance at Date (LCY)` | Decimal |  | Tarih itibarıyla bakiye, yerel para biriminde; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 96 |
| `Debit Amount` | Decimal |  | Borç tutarı; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 97 |
| `Credit Amount` | Decimal |  | Alacak tutarı; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 98 |
| `Debit Amount (LCY)` | Decimal |  | Borç tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 99 |
| `Credit Amount (LCY)` | Decimal |  | Alacak tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 100 |
| `Bank Branch No.` | Text | 20 | Banka şube kodu | 101 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Check Report ID` | Integer |  | Çek raporu numarası | 108 |
| `Check Report Name` | Text | 250 | Çek raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 109 |
| `IBAN` | Code | 50 | IBAN | 110 |
| `SWIFT Code` | Code | 20 | SWIFT kodu | 111 |
| `Bank Statement Import Format` | Code | 20 | Banka ekstresi içe aktarma biçimi | 113 |
| `Credit Transfer Msg. Nos.` | Code | 20 | Havale mesajı numara serisi | 115 |
| `Direct Debit Msg. Nos.` | Code | 20 | Otomatik tahsilat mesajı numara serisi | 116 |
| `SEPA Direct Debit Exp. Format` | Code | 20 | SEPA otomatik tahsilat dosya biçimi | 117 |
| `Bank Stmt. Service Record ID` | RecordId |  | Banka ekstresi servisi kaydı | 121 |
| `Transaction Import Timespan` | Integer |  | İçe aktarılacak gün aralığı | 123 |
| `Automatic Stmt. Import Enabled` | Boolean |  | Ekstre kendiliğinden içe aktarılsın | 124 |
| `IntercompanyEnable` | Boolean |  | Şirketler arası kullanıma açık | 130 |
| `Image` | Media |  | Resim (medya) | 140 |
| `Creditor No.` | Code | 35 | Alacaklı numarası | 170 |
| `Payment Export Format` | Code | 20 | Ödeme dosyası biçimi | 1210 |
| `Bank Clearing Code` | Text | 50 | Banka takas kodu | 1211 |
| `Bank Clearing Standard` | Text | 50 | Banka takas standardı | 1212 |
| `Match Tolerance Type` | Option |  | Eşleştirme toleransı türü (0 Yüzde, 1 Tutar) | 1250 |
| `Match Tolerance Value` | Decimal |  | Eşleştirme toleransı değeri | 1251 |
| `Disable Automatic Pmt Matching` | Boolean |  | Ödemeleri otomatik eşleştirmeyi kapat | 1252 |
| `Disable Bank Rec. Optimization` | Boolean |  | Banka mutabakatı iyileştirmesini kapat | 1253 |
| `Positive Pay Export Code` | Code | 20 | Çek bildirimi (Positive Pay) dosya kodu | 1260 |
| `Check Transmitted` | Boolean |  | Çek iletildi | 1280 |
| `Mobile Phone No.` | Text | 30 | Cep telefonu | 5061 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Bank Acc. Posting Group` | [`Bank Account Posting Group`](#bank-account-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Our Contact Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Pmt. Rec. No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `SWIFT Code` | [`SWIFT Code`](#swift-code) | Code ile eşleşir |
| `Bank Statement Import Format` | [`Bank Export/Import Setup`](#bank-exportimport-setup) | Code ile eşleşir |
| `Credit Transfer Msg. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Direct Debit Msg. Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `SEPA Direct Debit Exp. Format` | [`Bank Export/Import Setup`](#bank-exportimport-setup) | Code ile eşleşir |
| `Payment Export Format` | [`Bank Export/Import Setup`](#bank-exportimport-setup) | Code ile eşleşir |
| `Bank Clearing Standard` | [`Bank Clearing Standard`](#bank-clearing-standard) | Code ile eşleşir |
| `Positive Pay Export Code` | [`Bank Export/Import Setup`](#bank-exportimport-setup) | Code ile eşleşir |

## Bank Account Ledger Entry

Banka hareketleri

> Tablo numarası 271. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Account Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Account Ledger Entry]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Amount` | Decimal |  | Tutar | 13 |
| `Remaining Amount` | Decimal |  | Kalan tutar | 14 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 17 |
| `Bank Acc. Posting Group` | Code | 20 | Banka hesabı muhasebe grubu | 22 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 23 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 24 |
| `Our Contact Code` | Code | 20 | Bizdeki sorumlu kişi kodu | 25 |
| `User ID` | Code | 50 | Kullanıcı | 27 |
| `Source Code` | Code | 10 | Kaynak kodu | 28 |
| `Open` | Boolean |  | Açık mı | 36 |
| `Positive` | Boolean |  | Artı tutarlı mı | 43 |
| `Closed by Entry No.` | Integer |  | Kapatan kaydın numarası | 44 |
| `Closed at Date` | Date |  | Kapanma tarihi | 45 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 48 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 49 |
| `Reason Code` | Code | 10 | Neden kodu | 50 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 51 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 52 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 53 |
| `Statement Status` | Option |  | Ekstre mutabakat durumu (0 Açık, 1 Banka hareketi eşleşti, 2 Çek hareketi eşleşti, 3 Kapandı) | 55 |
| `Statement No.` | Code | 20 | Ekstre numarası | 56 |
| `Statement Line No.` | Integer |  | Ekstre satır numarası | 57 |
| `Debit Amount` | Decimal |  | Borç tutarı | 58 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 59 |
| `Debit Amount (LCY)` | Decimal |  | Borç tutarı, yerel para biriminde | 60 |
| `Credit Amount (LCY)` | Decimal |  | Alacak tutarı, yerel para biriminde | 61 |
| `Document Date` | Date |  | Belge tarihi | 62 |
| `External Document No.` | Code | 35 | Dış belge numarası | 63 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 64 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 65 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 66 |
| `Statement Date` | Date |  | Ekstre tarihi; FlowField, SQL'de yok, kaynağı Bank Acc. Reconciliation | 67 |
| `Check Ledger Entries` | Integer |  | Bağlı çek hareketi sayısı; FlowField, SQL'de yok, kaynağı Check Ledger Entry | 70 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `EA Corp Card Trans Entry No.` | Integer |  | Kart işleminin kayıt numarası; Expense Agent eklentisi | 7420 |
| `EA Corp Card Settle Entry No.` | Integer |  | Kart borcu ödemesinin kayıt numarası; Expense Agent eklentisi | 7421 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Bank Acc. Posting Group` | [`Bank Account Posting Group`](#bank-account-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Our Contact Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Closed by Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Entry No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Bal. Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Bal. Account Type = Employee iken |
| `Statement No.` | [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Statement No. ile eşleşir; Bank Account No. = Bank Account No. |
| `Statement Line No.` | [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Statement Line No. ile eşleşir; Bank Account No. = Bank Account No.; Statement No. = Statement No. |
| `Reversed by Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Entry No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `EA Corp Card Trans Entry No.` | [`EA Corp Card Trans`](28-masraf.md#ea-corp-card-trans) | Entry No. ile eşleşir |
| `EA Corp Card Settle Entry No.` | [`EA Corp Card Settlement`](28-masraf.md#ea-corp-card-settlement) | Settlement Entry No. ile eşleşir |

## Bank Account Posting Group

Banka hesabı muhasebe grupları

> Tablo numarası 277. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Account Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Account Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Check Ledger Entry

Düzenlenen çeklerin hareketleri

> Tablo numarası 272. SQL adı: Business Central'da `[ŞİRKET ADI$Check Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Check Ledger Entry]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 2 |
| `Bank Account Ledger Entry No.` | Integer |  | Banka hareketi numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Amount` | Decimal |  | Tutar | 8 |
| `Check Date` | Date |  | Çek tarihi | 9 |
| `Check No.` | Code | 20 | Çek numarası | 10 |
| `Check Type` | Option |  | Çek türü (0 Toplam çek, 1 Kısmi çek) | 11 |
| `Bank Payment Type` | Enum |  | Banka ödeme türü (0 boş, 1 Bilgisayar çeki, 2 El çeki, 3 Elektronik ödeme, 4 Elektronik ödeme (IAT)) | 12 |
| `Entry Status` | Option |  | Çekin durumu (0 boş, 1 Yazdırıldı, 2 İptal edildi, 3 Kaydedildi, 4 Mali iptali yapıldı, 5 Deneme baskısı, 6 Dışa aktarıldı, 7 İletildi) | 13 |
| `Original Entry Status` | Option |  | Çekin önceki durumu (0 boş, 1 Yazdırıldı, 2 İptal edildi, 3 Kaydedildi, 4 Mali iptali yapıldı) | 14 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 15 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 16 |
| `Open` | Boolean |  | Açık mı | 17 |
| `Statement Status` | Option |  | Ekstre mutabakat durumu (0 Açık, 1 Banka hareketi eşleşti, 2 Çek hareketi eşleşti, 3 Kapandı) | 18 |
| `Statement No.` | Code | 20 | Ekstre numarası | 19 |
| `Statement Line No.` | Integer |  | Ekstre satır numarası | 20 |
| `User ID` | Code | 50 | Kullanıcı | 21 |
| `External Document No.` | Code | 35 | Dış belge numarası | 22 |
| `Data Exch. Entry No.` | Integer |  | Veri alışverişi kayıt numarası | 23 |
| `Data Exch. Voided Entry No.` | Integer |  | İptal edilen veri alışverişi kaydı | 24 |
| `Positive Pay Exported` | Boolean |  | Çek bildirimi dosyasına aktarıldı | 25 |
| `Print Gen Jnl Line SystemId` | Guid |  | Yazdırılan günlük satırının SystemId değeri | 27 |
| `Withholding Tax Amount` | Decimal |  | Stopaj tutarı; Withholding Tax eklentisi | 6784 |
| `WHT Interest Amount` | Decimal |  | Faiz tutarı (stopajlı ödeme); Withholding Tax eklentisi | 6786 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |
| `Bank Account Ledger Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Entry No. ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Statement No.` | [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Statement No. ile eşleşir; Bank Account No. = Bank Account No. |
| `Statement Line No.` | [`Bank Acc. Reconciliation Line`](#bank-acc-reconciliation-line) | Statement Line No. ile eşleşir; Bank Account No. = Bank Account No.; Statement No. = Statement No. |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Entry No. ile eşleşir |
| `Data Exch. Voided Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Entry No. ile eşleşir |

## Bank Acc. Reconciliation

Açık banka mutabakatı başlıkları

> Tablo numarası 273. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Acc_ Reconciliation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Acc_ Reconciliation]`.

**Birincil anahtar:** `Statement Type`, `Bank Account No.`, `Statement No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Statement No.` | Code | 20 | Ekstre numarası | 2 |
| `Statement Ending Balance` | Decimal |  | Ekstre kapanış bakiyesi | 3 |
| `Statement Date` | Date |  | Ekstre tarihi | 4 |
| `Balance Last Statement` | Decimal |  | Son ekstre bakiyesi | 5 |
| `Bank Statement` | Blob |  | Banka ekstresi dosyası | 6 |
| `Total Balance on Bank Account` | Decimal |  | Banka hesabının toplam bakiyesi; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 7 |
| `Total Applied Amount` | Decimal |  | Eşleştirilen toplam tutar; FlowField, SQL'de yok, kaynağı Bank Acc. Reconciliation Line | 8 |
| `Total Transaction Amount` | Decimal |  | Toplam işlem tutarı; FlowField, SQL'de yok, kaynağı Bank Acc. Reconciliation Line | 9 |
| `Total Unposted Applied Amount` | Decimal |  | Eşleştirilip kaydedilmeyen tutar; FlowField, SQL'de yok, kaynağı Bank Acc. Reconciliation Line | 10 |
| `Total Difference` | Decimal |  | Toplam fark; FlowField, SQL'de yok, kaynağı Bank Acc. Reconciliation Line | 11 |
| `Total Paid Amount` | Decimal |  | Toplam çıkan tutar; FlowField, SQL'de yok, kaynağı Bank Acc. Reconciliation Line | 12 |
| `Total Received Amount` | Decimal |  | Toplam giren tutar; FlowField, SQL'de yok, kaynağı Bank Acc. Reconciliation Line | 13 |
| `Statement Type` | Enum |  | Ekstre türü (0 Banka mutabakatı, 1 Ödeme eşleştirme) | 20 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 21 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 22 |
| `Post Payments Only` | Boolean |  | Yalnızca ödemeleri kaydet | 23 |
| `Import Posted Transactions` | Option |  | Kaydedilmiş işlemleri de içe aktar (0 boş, 1 Evet, 2 Hayır) | 24 |
| `Total Outstd Bank Transactions` | Decimal |  | Bekleyen banka işlemleri toplamı; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 25 |
| `Total Outstd Payments` | Decimal |  | Bekleyen ödemeler toplamı; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 26 |
| `Bank Account Balance (LCY)` | Decimal |  | Banka hesabı bakiyesi, yerel para biriminde; FlowField, SQL'de yok, kaynağı Bank Account Ledger Entry | 28 |
| `Total Positive Adjustments` | Decimal |  | Artı farkların toplamı; FlowField, SQL'de yok, kaynağı Bank Acc. Reconciliation Line | 29 |
| `Total Negative Adjustments` | Decimal |  | Eksi farkların toplamı; FlowField, SQL'de yok, kaynağı Bank Acc. Reconciliation Line | 30 |
| `Copy VAT Setup to Jnl. Line` | Boolean |  | KDV ayarı günlük satırına kopyalansın | 33 |
| `Bank Account Name` | Text | 100 | Banka hesabı adı; FlowField, SQL'de yok, kaynağı Bank Account | 50 |
| `Allow Duplicated Transactions` | Boolean |  | Yinelenen işlemlere izin ver | 51 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Bank Acc. Reconciliation Line

Açık banka mutabakatı satırları (ekstre satırları)

> Tablo numarası 274. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Acc_ Reconciliation Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Acc_ Reconciliation Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Birincil anahtar:** `Statement Type`, `Bank Account No.`, `Statement No.`, `Statement Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Statement No.` | Code | 20 | Ekstre numarası | 2 |
| `Statement Line No.` | Integer |  | Ekstre satır numarası | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Transaction Date` | Date |  | İşlem tarihi | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Statement Amount` | Decimal |  | Ekstre tutarı | 7 |
| `Difference` | Decimal |  | Fark | 8 |
| `Applied Amount` | Decimal |  | Eşleştirilen tutar | 9 |
| `Applied Entries` | Integer |  | Eşleştirilen hareket sayısı | 11 |
| `Value Date` | Date |  | Valör tarihi | 12 |
| `Ready for Application` | Boolean |  | Eşleştirmeye hazır | 13 |
| `Check No.` | Code | 20 | Çek numarası | 14 |
| `Related-Party Name` | Text | 250 | Karşı tarafın adı | 15 |
| `Additional Transaction Info` | Text | 100 | Ek işlem bilgisi | 16 |
| `Data Exch. Entry No.` | Integer |  | Veri alışverişi kayıt numarası | 17 |
| `Data Exch. Line No.` | Integer |  | Veri alışverişi satır numarası | 18 |
| `Statement Type` | Enum |  | Ekstre türü (0 Banka mutabakatı, 1 Ödeme eşleştirme) | 20 |
| `Account Type` | Enum |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 21 |
| `Account No.` | Code | 20 | Hesap numarası | 22 |
| `Transaction Text` | Text | 140 | İşlem metni | 23 |
| `Related-Party Bank Acc. No.` | Text | 100 | Karşı tarafın banka hesabı | 24 |
| `Related-Party Address` | Text | 100 | Karşı tarafın adresi | 25 |
| `Related-Party City` | Text | 50 | Karşı tarafın ili/ilçesi | 26 |
| `Payment Reference No.` | Code | 50 | Ödeme referans numarası | 27 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 31 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 32 |
| `Match Confidence` | Enum |  | Eşleşme güveni (0 Yok, 1 Düşük, 2 Orta, 3 Yüksek, 4 Yüksek (metin-hesap eşlemesi), 5 Elle, 6 Kabul edildi); FlowField, SQL'de yok, kaynağı Applied Payment Entry | 50 |
| `Match Quality` | Integer |  | Eşleşme puanı; FlowField, SQL'de yok, kaynağı Applied Payment Entry | 51 |
| `Sorting Order` | Integer |  | Sıralama değeri | 60 |
| `Parent Line No.` | Integer |  | Üst satır numarası | 61 |
| `Transaction ID` | Text | 50 | Banka işlem numarası | 70 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `EA Corp Card Trans Entry No.` | Integer |  | Kart işleminin kayıt numarası; Expense Agent eklentisi | 7420 |
| `EA Posted Exp. Report No.` | Code | 20 | Kaydedilmiş masraf raporu numarası; Expense Agent eklentisi | 7421 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |
| `Statement No.` | [`Bank Acc. Reconciliation`](#bank-acc-reconciliation) | Statement No. ile eşleşir; Bank Account No. = Bank Account No. |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Entry No. ile eşleşir |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Account Type = Fixed Asset iken |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Account Type = Employee iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `EA Corp Card Trans Entry No.` | [`EA Corp Card Trans`](28-masraf.md#ea-corp-card-trans) | Entry No. ile eşleşir |
| `EA Posted Exp. Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | No. ile eşleşir |

## Bank Account Statement

Kaydedilmiş banka ekstresi başlıkları

> Tablo numarası 275. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Account Statement$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Account Statement]`.

**Birincil anahtar:** `Bank Account No.`, `Statement No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Statement No.` | Code | 20 | Ekstre numarası | 2 |
| `Statement Ending Balance` | Decimal |  | Ekstre kapanış bakiyesi | 3 |
| `Statement Date` | Date |  | Ekstre tarihi | 4 |
| `Balance Last Statement` | Decimal |  | Son ekstre bakiyesi | 5 |
| `Bank Account Name` | Text | 100 | Banka hesabı adı; FlowField, SQL'de yok, kaynağı Bank Account | 50 |
| `G/L Balance at Posting Date` | Decimal |  | Kayıt tarihindeki muhasebe bakiyesi | 100 |
| `Outstd. Payments at Posting` | Decimal |  | Kayıt anında bekleyen ödemeler | 101 |
| `Outstd. Transact. at Posting` | Decimal |  | Kayıt anında bekleyen işlemler | 102 |
| `Total Pos. Diff. at Posting` | Decimal |  | Kayıt anındaki artı farklar | 103 |
| `Total Neg. Diff. at Posting` | Decimal |  | Kayıt anındaki eksi farklar | 104 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |

## Bank Account Statement Line

Kaydedilmiş banka ekstresi satırları

> Tablo numarası 276. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Account Statement Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Account Statement Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Birincil anahtar:** `Bank Account No.`, `Statement No.`, `Statement Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Statement No.` | Code | 20 | Ekstre numarası | 2 |
| `Statement Line No.` | Integer |  | Ekstre satır numarası | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Transaction Date` | Date |  | İşlem tarihi | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Statement Amount` | Decimal |  | Ekstre tutarı | 7 |
| `Difference` | Decimal |  | Fark | 8 |
| `Applied Amount` | Decimal |  | Eşleştirilen tutar | 9 |
| `Type` | Enum |  | Tür (0 Banka hareketi, 1 Çek hareketi, 2 Fark) | 10 |
| `Applied Entries` | Integer |  | Eşleştirilen hareket sayısı | 11 |
| `Value Date` | Date |  | Valör tarihi | 12 |
| `Check No.` | Code | 20 | Çek numarası | 14 |
| `Transaction ID` | Text | 50 | Banka işlem numarası | 70 |
| `EA Corp Card Trans Entry No.` | Integer |  | Kart işleminin kayıt numarası; Expense Agent eklentisi | 7420 |
| `EA Posted Exp. Report No.` | Code | 20 | Kaydedilmiş masraf raporu numarası; Expense Agent eklentisi | 7421 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |
| `Statement No.` | [`Bank Account Statement`](#bank-account-statement) | Statement No. ile eşleşir; Bank Account No. = Bank Account No. |
| `EA Corp Card Trans Entry No.` | [`EA Corp Card Trans`](28-masraf.md#ea-corp-card-trans) | Entry No. ile eşleşir |
| `EA Posted Exp. Report No.` | [`Posted Expense Report Header`](28-masraf.md#posted-expense-report-header) | No. ile eşleşir |

## Applied Payment Entry

Ekstre satırının eşleştirildiği hareketler

> Tablo numarası 1294. SQL adı: Business Central'da `[ŞİRKET ADI$Applied Payment Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Applied Payment Entry]`.

**Birincil anahtar:** `Statement Type`, `Bank Account No.`, `Statement No.`, `Statement Line No.`, `Account Type`, `Account No.`, `Applies-to Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Statement No.` | Code | 20 | Ekstre numarası | 2 |
| `Statement Line No.` | Integer |  | Ekstre satır numarası | 3 |
| `Statement Type` | Enum |  | Ekstre türü (0 Banka mutabakatı, 1 Ödeme eşleştirme) | 20 |
| `Account Type` | Enum |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 21 |
| `Account No.` | Code | 20 | Hesap numarası | 22 |
| `Applies-to Entry No.` | Integer |  | Kapatılacak hareket numarası | 23 |
| `Applied Amount` | Decimal |  | Eşleştirilen tutar | 24 |
| `Applied Pmt. Discount` | Decimal |  | Uygulanan peşin iskontosu | 29 |
| `Quality` | Integer |  | Eşleşme puanı | 30 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 31 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 32 |
| `Document No.` | Code | 20 | Belge numarası | 33 |
| `Description` | Text | 100 | Açıklama | 34 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 35 |
| `Due Date` | Date |  | Vade tarihi | 36 |
| `External Document No.` | Code | 35 | Dış belge numarası | 37 |
| `Match Confidence` | Enum |  | Eşleşme güveni (0 Yok, 1 Düşük, 2 Orta, 3 Yüksek, 4 Yüksek (metin-hesap eşlemesi), 5 Elle, 6 Kabul edildi) | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |
| `Statement No.` | [`Bank Acc. Reconciliation`](#bank-acc-reconciliation) | Statement No. ile eşleşir; Bank Account No. = Bank Account No.; Statement Type = Statement Type |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Account Type = Fixed Asset iken |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Applies-to Entry No.` | [`G/L Entry`](01-finans.md#gl-entry) | Entry No. ile eşleşir; Account Type = G/L Account iken |
| `Applies-to Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Entry No. ile eşleşir; Account Type = Customer iken |
| `Applies-to Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Entry No. ile eşleşir; Account Type = Vendor iken |
| `Applies-to Entry No.` | [`Bank Account Ledger Entry`](#bank-account-ledger-entry) | Entry No. ile eşleşir; Account Type = Bank Account iken |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Posted Payment Recon. Hdr

Kaydedilmiş ödeme mutabakatı başlıkları

> Tablo numarası 1295. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Payment Recon_ Hdr$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Payment Recon_ Hdr]`.

**Birincil anahtar:** `Bank Account No.`, `Statement No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Statement No.` | Code | 20 | Ekstre numarası | 2 |
| `Statement Ending Balance` | Decimal |  | Ekstre kapanış bakiyesi | 3 |
| `Statement Date` | Date |  | Ekstre tarihi | 4 |
| `Bank Statement` | Blob |  | Banka ekstresi dosyası | 6 |
| `Is Reconciled` | Boolean |  | Mutabakatı tamam; FlowField, SQL'de yok, kaynağı Posted Payment Recon. Line | 10 |
| `Is Reversed` | Boolean |  | Ters kaydı yapıldı | 11 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 12 |
| `Entries found with G/L Reg.` | Boolean |  | Muhasebe defterinde bulunan kayıt | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |

## Posted Payment Recon. Line

Kaydedilmiş ödeme mutabakatı satırları

> Tablo numarası 1296. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Payment Recon_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Payment Recon_ Line]`.

**Birincil anahtar:** `Bank Account No.`, `Statement No.`, `Statement Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Statement No.` | Code | 20 | Ekstre numarası | 2 |
| `Statement Line No.` | Integer |  | Ekstre satır numarası | 3 |
| `Document No.` | Code | 20 | Belge numarası | 4 |
| `Transaction Date` | Date |  | İşlem tarihi | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Statement Amount` | Decimal |  | Ekstre tutarı | 7 |
| `Difference` | Decimal |  | Fark | 8 |
| `Applied Amount` | Decimal |  | Eşleştirilen tutar | 9 |
| `Type` | Option |  | Tür (0 Banka hareketi, 1 Çek hareketi, 2 Fark) | 10 |
| `Applied Entries` | Integer |  | Eşleştirilen hareket sayısı | 11 |
| `Value Date` | Date |  | Valör tarihi | 12 |
| `Check No.` | Code | 20 | Çek numarası | 14 |
| `Related-Party Name` | Text | 250 | Karşı tarafın adı | 15 |
| `Additional Transaction Info` | Text | 100 | Ek işlem bilgisi | 16 |
| `Data Exch. Entry No.` | Integer |  | Veri alışverişi kayıt numarası | 17 |
| `Data Exch. Line No.` | Integer |  | Veri alışverişi satır numarası | 18 |
| `Account Type` | Enum |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 21 |
| `Account No.` | Code | 20 | Hesap numarası | 22 |
| `Applied Document No.` | Text | 250 | Kapatılan belge numarası | 23 |
| `Applied Entry No.` | Text | 250 | Kapatılan hareket numarası | 24 |
| `Transaction ID` | Text | 250 | Banka işlem numarası | 70 |
| `Reconciled` | Boolean |  | Mutabık | 71 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |
| `Statement No.` | [`Posted Payment Recon. Hdr`](#posted-payment-recon-hdr) | Statement No. ile eşleşir; Bank Account No. = Bank Account No. |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Entry No. ile eşleşir |
| `Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Account Type = Fixed Asset iken |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |

## Bank Pmt. Appl. Rule

Otomatik ödeme eşleştirme kuralları

> Tablo numarası 1252. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Pmt_ Appl_ Rule$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Pmt_ Appl_ Rule]`.

**Birincil anahtar:** `Match Confidence`, `Priority`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Match Confidence` | Option |  | Eşleşme güveni (0 Yok, 1 Düşük, 2 Orta, 3 Yüksek) | 1 |
| `Priority` | Integer |  | Öncelik | 2 |
| `Related Party Matched` | Option |  | Karşı taraf eşleşmesi (0 Dikkate alınmaz, 1 Tamamen, 2 Kısmen, 3 Hayır) | 3 |
| `Doc. No./Ext. Doc. No. Matched` | Option |  | Belge numarası eşleşmesi (0 Dikkate alınmaz, 1 Evet, 2 Hayır, 3 Evet, birden çok) | 4 |
| `Amount Incl. Tolerance Matched` | Option |  | Tolerans içinde tutar eşleşmesi (0 Dikkate alınmaz, 1 Tek eşleşme, 2 Birden çok eşleşme, 3 Eşleşme yok) | 5 |
| `Direct Debit Collect. Matched` | Option |  | Otomatik tahsilat eşleşmesi (0 Dikkate alınmaz, 1 Evet, 2 Hayır) | 6 |
| `Score` | Integer |  | Puan | 30 |
| `Review Required` | Boolean |  | İnceleme gerekli | 40 |
| `Apply Immediatelly` | Boolean |  | Hemen uygula | 41 |

## Text-to-Account Mapping

Ekstre metnini hesaba bağlayan eşlemeler

> Tablo numarası 1251. SQL adı: Business Central'da `[ŞİRKET ADI$Text-to-Account Mapping$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Text-to-Account Mapping]`.

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 1 |
| `Mapping Text` | Text | 250 | Aranan metin | 2 |
| `Debit Acc. No.` | Code | 20 | Borç hesabı numarası | 3 |
| `Credit Acc. No.` | Code | 20 | Alacak hesabı numarası | 4 |
| `Bal. Source Type` | Option |  | Karşı kaynak türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı) | 5 |
| `Bal. Source No.` | Code | 20 | Karşı kaynak numarası | 6 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Debit Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Credit Acc. No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Bal. Source No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Source Type = G/L Account iken |
| `Bal. Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Source Type = Customer iken |
| `Bal. Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Source Type = Vendor iken |
| `Bal. Source No.` | [`Bank Account`](#bank-account) | No. ile eşleşir; Bal. Source Type = Bank Account iken |
| `Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |

## Bank Export/Import Setup

Banka dosyası içe ve dışa aktarma tanımları

> Tablo numarası 1200. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Export_Import Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Export_Import Setup]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Direction` | Option |  | Yön (0 Dışa aktarma, 1 İçe aktarma, 2 Çek bildirimi (Positive Pay) verme) | 3 |
| `Processing Codeunit ID` | Integer |  | İşlemi yapan codeunit numarası | 4 |
| `Processing Codeunit Name` | Text | 249 | İşlemi yapan codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 5 |
| `Processing XMLport ID` | Integer |  | İşlemi yapan XMLport numarası | 6 |
| `Processing XMLport Name` | Text | 249 | İşlemi yapan XMLport adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 7 |
| `Data Exch. Def. Code` | Code | 20 | Veri alışverişi tanımı kodu | 8 |
| `Data Exch. Def. Name` | Text | 100 | Veri alışverişi tanımı adı; FlowField, SQL'de yok, kaynağı Data Exch. Def | 9 |
| `Preserve Non-Latin Characters` | Boolean |  | Latin dışı karakterleri koru | 10 |
| `Check Export Codeunit` | Integer |  | Dosya denetimi codeunit numarası | 11 |
| `Check Export Codeunit Name` | Text | 249 | Dosya denetimi codeunit adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. Def. Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir; Direction = Import iken |

## Bank Clearing Standard

Banka takas standartları

> Tablo numarası 1280. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Clearing Standard$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Clearing Standard]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Text | 50 | Kod | 1 |
| `Description` | Text | 80 | Açıklama | 2 |

## SWIFT Code

SWIFT kodları

> Tablo numarası 1210. SQL adı: Business Central'da `[ŞİRKET ADI$SWIFT Code$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$SWIFT Code]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 100 | Ad | 2 |

## Payment Method

Ödeme yöntemleri (nakit, havale, çek)

> Tablo numarası 289. SQL adı: Business Central'da `[ŞİRKET ADI$Payment Method$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payment Method]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Banka hesabı) | 3 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 4 |
| `Direct Debit` | Boolean |  | Otomatik tahsilat | 6 |
| `Direct Debit Pmt. Terms Code` | Code | 10 | Otomatik tahsilat ödeme koşulu kodu | 7 |
| `Pmt. Export Line Definition` | Code | 20 | Ödeme dosyası satır tanımı | 8 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 11 |
| `Payment Means Code` | Code | 3 | Elektronik fatura ödeme aracı kodu | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Direct Debit Pmt. Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |

## Payment Method Translation

Ödeme yöntemi açıklamalarının çevirileri

> Tablo numarası 466. SQL adı: Business Central'da `[ŞİRKET ADI$Payment Method Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payment Method Translation]`.

**Birincil anahtar:** `Payment Method Code`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Payment Method Code` | [`Payment Method`](#payment-method) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Payment Registration Setup

Tahsilat kayıt sayfasının kullanıcı ayarları

> Tablo numarası 980. SQL adı: Business Central'da `[ŞİRKET ADI$Payment Registration Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payment Registration Setup]`.

**Birincil anahtar:** `User ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Code | 50 | Kullanıcı | 1 |
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 2 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 3 |
| `Bal. Account Type` | Option |  | Karşı hesap türü (0 boş, 1 Ana hesap, 2 Banka hesabı) | 4 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 5 |
| `Use this Account as Def.` | Boolean |  | Bu hesabı varsayılan yap | 6 |
| `Auto Fill Date Received` | Boolean |  | Alındığı tarihi kendiliğinden doldur | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |

## Credit Transfer Register

Havale dosyalarının defteri

> Tablo numarası 1205. SQL adı: Business Central'da `[ŞİRKET ADI$Credit Transfer Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Credit Transfer Register]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Identifier` | Code | 20 | Tanımlayıcı | 2 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 3 |
| `Created by User` | Code | 50 | Oluşturan kullanıcı | 4 |
| `Status` | Option |  | Durum (0 İptal edildi, 1 Dosya oluşturuldu, 2 Dosya yeniden oluşturuldu) | 5 |
| `No. of Transfers` | Integer |  | Havale sayısı; FlowField, SQL'de yok, kaynağı Credit Transfer Entry | 6 |
| `From Bank Account No.` | Code | 20 | Gönderen banka hesabı numarası | 7 |
| `From Bank Account Name` | Text | 100 | Gönderen banka hesabı adı; FlowField, SQL'de yok, kaynağı Bank Account | 8 |
| `Exported File` | Blob |  | Üretilen dosya | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Created by User` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `From Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |

## Credit Transfer Entry

Havale dosyalarındaki ödemeler

> Tablo numarası 1206. SQL adı: Business Central'da `[ŞİRKET ADI$Credit Transfer Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Credit Transfer Entry]`.

**Birincil anahtar:** `Credit Transfer Register No.`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Credit Transfer Register No.` | Integer |  | Havale defteri numarası | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `Account Type` | Enum |  | Hesap türü (0 Müşteri, 1 Satıcı, 2 Çalışan) | 3 |
| `Account No.` | Code | 20 | Hesap numarası | 4 |
| `Applies-to Entry No.` | Integer |  | Kapatılacak hareket numarası | 5 |
| `Transfer Date` | Date |  | Havale tarihi | 6 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 7 |
| `Transfer Amount` | Decimal |  | Havale tutarı | 8 |
| `Transaction ID` | Text | 35 | Banka işlem numarası | 9 |
| `Canceled` | Boolean |  | İptal edildi; FlowField, SQL'de yok, kaynağı Credit Transfer Register | 10 |
| `Recipient Bank Acc. No.` | Code | 50 | Alıcının banka hesabı kodu | 11 |
| `Message to Recipient` | Text | 140 | Alıcıya mesaj | 12 |
| `Recipient IBAN` | Code | 50 | Alıcının IBAN'ı | 13 |
| `Recipient Bank Account No.` | Code | 30 | Alıcının banka hesap numarası | 14 |
| `Recipient Name` | Text | 100 | Alıcının adı | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Credit Transfer Register No.` | [`Credit Transfer Register`](#credit-transfer-register) | No. ile eşleşir |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Applies-to Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Entry No. ile eşleşir; Account Type = Customer iken |
| `Applies-to Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Entry No. ile eşleşir; Account Type = Vendor iken |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Direct Debit Collection

Otomatik tahsilat dosyası başlıkları

> Tablo numarası 1207. SQL adı: Business Central'da `[ŞİRKET ADI$Direct Debit Collection$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Direct Debit Collection]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Identifier` | Code | 20 | Tanımlayıcı | 2 |
| `Created Date-Time` | DateTime |  | Oluşturma zamanı | 3 |
| `Created by User` | Code | 50 | Oluşturan kullanıcı | 4 |
| `Status` | Option |  | Durum (0 Yeni, 1 İptal edildi, 2 Dosya oluşturuldu, 3 Kaydedildi, 4 Kapandı) | 5 |
| `No. of Transfers` | Integer |  | Havale sayısı; FlowField, SQL'de yok, kaynağı Direct Debit Collection Entry | 6 |
| `To Bank Account No.` | Code | 20 | Alacaklı banka hesabı numarası | 7 |
| `To Bank Account Name` | Text | 100 | Alacaklı banka hesabı adı; FlowField, SQL'de yok, kaynağı Bank Account | 8 |
| `Message ID` | Code | 35 | Mesaj numarası | 9 |
| `Partner Type` | Enum |  | Taraf türü (0 boş, 1 Şirket, 2 Kişi) | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Created by User` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `To Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |

## Direct Debit Collection Entry

Otomatik tahsilat dosyası satırları

> Tablo numarası 1208. SQL adı: Business Central'da `[ŞİRKET ADI$Direct Debit Collection Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Direct Debit Collection Entry]`.

**Birincil anahtar:** `Direct Debit Collection No.`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Direct Debit Collection No.` | Integer |  | Otomatik tahsilat numarası | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `Customer No.` | Code | 20 | Müşteri numarası | 3 |
| `Applies-to Entry No.` | Integer |  | Kapatılacak hareket numarası | 4 |
| `Transfer Date` | Date |  | Havale tarihi | 5 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 6 |
| `Transfer Amount` | Decimal |  | Havale tutarı | 7 |
| `Transaction ID` | Text | 35 | Banka işlem numarası | 8 |
| `Sequence Type` | Option |  | Sıra türü (0 Tek seferlik, 1 İlk, 2 Yinelenen, 3 Son) | 9 |
| `Status` | Option |  | Durum (0 Yeni, 1 Dosya oluşturuldu, 2 Reddedildi, 3 Kaydedildi) | 10 |
| `Mandate ID` | Code | 35 | Talimat numarası | 11 |
| `Mandate Type of Payment` | Option |  | Talimatın ödeme türü (0 Tek seferlik, 1 Yinelenen); FlowField, SQL'de yok, kaynağı SEPA Direct Debit Mandate | 12 |
| `Customer Name` | Text | 100 | Müşteri adı; FlowField, SQL'de yok, kaynağı Customer | 13 |
| `Applies-to Entry Document No.` | Code | 20 | Kapatılacak hareketin belge numarası; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 14 |
| `Applies-to Entry Description` | Text | 100 | Kapatılacak hareketin açıklaması; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 15 |
| `Applies-to Entry Posting Date` | Date |  | Kapatılacak hareketin kayıt tarihi; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 16 |
| `Applies-to Entry Currency Code` | Code | 10 | Kapatılacak hareketin para birimi; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 17 |
| `Applies-to Entry Amount` | Decimal |  | Kapatılacak hareketin tutarı; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 18 |
| `Applies-to Entry Rem. Amount` | Decimal |  | Kapatılacak hareketin kalan tutarı; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 19 |
| `Applies-to Entry Open` | Boolean |  | Kapatılacak hareket açık mı; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 20 |
| `Direct Debit Collection Status` | Option |  | Otomatik tahsilat durumu (0 Yeni, 1 İptal edildi, 2 Dosya oluşturuldu, 3 Kaydedildi, 4 Kapandı); FlowField, SQL'de yok, kaynağı Direct Debit Collection | 21 |
| `Payment Reference` | Code | 50 | Ödeme referansı; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 22 |
| `Message to Recipient` | Text | 140 | Alıcıya mesaj | 23 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Direct Debit Collection No.` | [`Direct Debit Collection`](#direct-debit-collection) | No. ile eşleşir |
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Applies-to Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Entry No. ile eşleşir; Customer No. = Customer No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Mandate ID` | [`SEPA Direct Debit Mandate`](#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Customer No. |

## SEPA Direct Debit Mandate

Müşterilerin SEPA otomatik tahsilat talimatları

> Tablo numarası 1230. SQL adı: Business Central'da `[ŞİRKET ADI$SEPA Direct Debit Mandate$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$SEPA Direct Debit Mandate]`.

**Birincil anahtar:** `ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `ID` | Code | 35 | Kimlik numarası | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Customer Bank Account Code` | Code | 20 | Müşteri banka hesabı kodu | 3 |
| `Valid From` | Date |  | Geçerlilik başlangıcı | 4 |
| `Valid To` | Date |  | Geçerlilik bitişi | 5 |
| `Date of Signature` | Date |  | İmza tarihi | 6 |
| `Type of Payment` | Option |  | Ödeme türü (0 Tek seferlik, 1 Yinelenen) | 7 |
| `Blocked` | Boolean |  | Bloke | 8 |
| `Expected Number of Debits` | Integer |  | Beklenen tahsilat sayısı | 9 |
| `Debit Counter` | Integer |  | Yapılan tahsilat sayısı | 10 |
| `No. Series` | Code | 20 | Numara serisi | 11 |
| `Closed` | Boolean |  | Kapandı | 12 |
| `Ignore Exp. Number of Debits` | Boolean |  | Beklenen tahsilat sayısını yok say | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir |
| `Customer Bank Account Code` | [`Customer Bank Account`](02-musteri.md#customer-bank-account) | Code ile eşleşir; Customer No. = Customer No. |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Online Bank Acc. Link

Banka hesabının çevrimiçi banka hesabıyla bağı

> Tablo numarası 777. SQL adı: Business Central'da `[ŞİRKET ADI$Online Bank Acc_ Link$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Online Bank Acc_ Link]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Online Bank Account ID` | Text | 250 | Çevrimiçi banka hesabı kimliği | 2 |
| `Online Bank ID` | Text | 250 | Çevrimiçi banka kimliği | 3 |
| `Automatic Logon Possible` | Boolean |  | Kendiliğinden oturum açılabilir | 4 |
| `Name` | Text | 50 | Ad | 5 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 6 |
| `Contact` | Text | 50 | İlgili kişi | 7 |
| `Bank Account No.` | Text | 30 | Banka hesap numarası | 8 |
| `Temp Linked Bank Account No.` | Code | 20 | Geçici olarak bağlanan banka hesabı | 100 |
| `ProviderId` | Text | 50 | Sağlayıcı kimliği | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |

## Payment Service Setup

Belgeye ödeme bağlantısı ekleyen hizmetler

> Tablo numarası 1060. SQL adı: Business Central'da `[ŞİRKET ADI$Payment Service Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payment Service Setup]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Text | 250 | Numara | 1 |
| `Name` | Text | 250 | Ad | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Enabled` | Boolean |  | Etkin | 4 |
| `Always Include on Documents` | Boolean |  | Belgelere her zaman ekle | 5 |
| `Setup Record ID` | RecordId |  | Kurulum kaydının RecordID değeri | 6 |
| `Setup Page ID` | Integer |  | Kurulum sayfası numarası | 7 |
| `Terms of Service` | Text | 250 | Hizmet koşulları bağlantısı | 8 |
| `Available` | Boolean |  | Kullanılabilir | 100 |
| `Management Codeunit ID` | Integer |  | Hizmeti yöneten codeunit numarası | 101 |

## Positive Pay Entry

Bankaya çek bildirimi (Positive Pay) gönderimleri

> Tablo numarası 1231. SQL adı: Business Central'da `[ŞİRKET ADI$Positive Pay Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Positive Pay Entry]`.

**Birincil anahtar:** `Bank Account No.`, `Upload Date-Time`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Upload Date-Time` | DateTime |  | Dosyanın gönderilme zamanı | 2 |
| `Last Upload Date` | Date |  | Son gönderme tarihi | 5 |
| `Last Upload Time` | Time |  | Son gönderme saati | 6 |
| `Number of Uploads` | Integer |  | Gönderme sayısı | 7 |
| `Number of Checks` | Integer |  | Çek sayısı | 8 |
| `Number of Voids` | Integer |  | İptal edilen çek sayısı | 9 |
| `Check Amount` | Decimal |  | Çeklerin tutarı | 10 |
| `Void Amount` | Decimal |  | İptal edilen çeklerin tutarı | 11 |
| `Confirmation Number` | Text | 20 | Bankanın onay numarası | 12 |
| `Exported File` | Blob |  | Üretilen dosya | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |

## Positive Pay Entry Detail

Çek bildirimindeki çekler

> Tablo numarası 1232. SQL adı: Business Central'da `[ŞİRKET ADI$Positive Pay Entry Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Positive Pay Entry Detail]`.

**Birincil anahtar:** `Bank Account No.`, `Upload Date-Time`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Upload Date-Time` | DateTime |  | Dosyanın gönderilme zamanı | 2 |
| `No.` | Integer |  | Numara | 3 |
| `Check No.` | Code | 20 | Çek numarası | 5 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 6 |
| `Document Type` | Option |  | Belge türü (0 Çek, 1 İptal) | 7 |
| `Document Date` | Date |  | Belge tarihi | 8 |
| `Amount` | Decimal |  | Tutar | 9 |
| `Payee` | Text | 100 | Çekin lehtarı | 10 |
| `User ID` | Code | 50 | Kullanıcı | 11 |
| `Update Date` | Date |  | Güncelleme tarihi | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |
| `Upload Date-Time` | [`Positive Pay Entry`](#positive-pay-entry) | Upload Date-Time ile eşleşir; Bank Account No. = Bank Account No. |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Bank Pmt. Appl. Settings

Otomatik ödeme eşleştirme ayarları (tek satır)

> Tablo numarası 1253. SQL adı: Business Central'da `[ŞİRKET ADI$Bank Pmt_ Appl_ Settings$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Bank Pmt_ Appl_ Settings]`.

**Birincil anahtar:** `PrimaryKey`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `PrimaryKey` | Code | 20 | Birincil anahtar | 1 |
| `Vendor Ledger Entries Matching` | Boolean |  | Satıcı hareketleriyle eşleştir | 3 |
| `Cust. Ledger Entries Matching` | Boolean |  | Müşteri hareketleriyle eşleştir | 4 |
| `Bank Ledger Entries Matching` | Boolean |  | Banka hareketleriyle eşleştir | 5 |
| `RelatedParty Name Matching` | Enum |  | Karşı taraf adını eşleştirme yöntemi (0 Metin benzerliği, 1 Sözcük sırası farklı tam eşleşme, 2 Kapalı) | 6 |
| `Bank Ledg Closing Doc No Match` | Boolean |  | Banka hareketini belge numarasıyla eşleştir | 7 |
| `Apply Man. Disable Suggestions` | Boolean |  | Elle eşleştirmede önerileri kapat | 8 |
| `Enable Apply Immediatelly` | Boolean |  | Hemen uygulama seçeneği açık | 9 |
| `Empl. Ledger Entries Matching` | Boolean |  | Çalışan hareketleriyle eşleştir | 10 |
| `Vend Ledg Hidden In Apply Man` | Boolean |  | Elle eşleştirmede satıcı hareketlerini gizle | 11 |
| `Cust Ledg Hidden In Apply Man` | Boolean |  | Elle eşleştirmede müşteri hareketlerini gizle | 12 |
| `Bank Ledg Hidden In Apply Man` | Boolean |  | Elle eşleştirmede banka hareketlerini gizle | 13 |
| `Empl Ledg Hidden In Apply Man` | Boolean |  | Elle eşleştirmede çalışan hareketlerini gizle | 14 |
| `Candidate Lookback (Days)` | Integer |  | Eşleştirmede geriye bakılacak gün sayısı | 15 |

## Payment Matching Details

Ödeme eşleştirme önerisinin açıklamaları

> Tablo numarası 1299. SQL adı: Business Central'da `[ŞİRKET ADI$Payment Matching Details$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payment Matching Details]`.

**Birincil anahtar:** `Statement Type`, `Bank Account No.`, `Statement No.`, `Statement Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 1 |
| `Statement No.` | Code | 20 | Ekstre numarası | 2 |
| `Statement Line No.` | Integer |  | Ekstre satır numarası | 3 |
| `Statement Type` | Enum |  | Ekstre türü (0 Banka mutabakatı, 1 Ödeme eşleştirme) | 4 |
| `Line No.` | Integer |  | Satır numarası | 5 |
| `Message` | Text | 250 | İleti | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Bank Account No.` | [`Bank Account`](#bank-account) | No. ile eşleşir |
| `Statement No.` | [`Bank Acc. Reconciliation`](#bank-acc-reconciliation) | Statement No. ile eşleşir; Bank Account No. = Bank Account No. |

## Pmt. Rec. Applied-to Entry

Ödeme mutabakatında kapatılan hareketler

> Tablo numarası 185. SQL adı: Business Central'da `[ŞİRKET ADI$Pmt_ Rec_ Applied-to Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Pmt_ Rec_ Applied-to Entry]`.

**Birincil anahtar:** `Entry No.`, `Entry Type`, `Bank Account No.`, `Statement No.`, `Statement Line No.`, `Applied by Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Entry Type` | Enum |  | Hareket türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan) | 2 |
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 3 |
| `Statement No.` | Code | 20 | Ekstre numarası | 4 |
| `Statement Line No.` | Integer |  | Ekstre satır numarası | 5 |
| `Applied by Entry No.` | Integer |  | Kapatan hareketin numarası | 6 |
| `Amount` | Decimal |  | Tutar | 7 |

## Payment Rec. Related Entry

Geri alınacak ödeme mutabakatının ilgili hareketleri

> Tablo numarası 184. SQL adı: Business Central'da `[ŞİRKET ADI$Payment Rec_ Related Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payment Rec_ Related Entry]`.

**Birincil anahtar:** `Entry No.`, `Entry Type`, `Bank Account No.`, `Statement No.`, `Statement Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Entry Type` | Enum |  | Hareket türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan) | 2 |
| `Bank Account No.` | Code | 20 | Banka hesap numarası | 3 |
| `Statement No.` | Code | 20 | Ekstre numarası | 4 |
| `Statement Line No.` | Integer |  | Ekstre satır numarası | 5 |
| `Unapplied` | Boolean |  | Kapaması geri alındı | 6 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 7 |
| `ToUnapply` | Boolean |  | Kapaması geri alınacak | 8 |
| `ToReverse` | Boolean |  | Ters kaydı yapılacak | 9 |

## Credit Trans Re-export History

Havale dosyasının yeniden oluşturulma geçmişi

> Tablo numarası 1209. SQL adı: Business Central'da `[ŞİRKET ADI$Credit Trans Re-export History$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Credit Trans Re-export History]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Credit Transfer Register No.` | Integer |  | Havale defteri numarası | 2 |
| `Re-export Date` | DateTime |  | Yeniden aktarma tarihi | 3 |
| `Re-exported By` | Code | 50 | Yeniden aktaran kullanıcı | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Credit Transfer Register No.` | [`Credit Transfer Register`](#credit-transfer-register) | No. ile eşleşir |

## Payment Jnl. Export Error Text

Ödeme dosyası oluştururken çıkan hatalar

> Tablo numarası 1228. SQL adı: Business Central'da `[ŞİRKET ADI$Payment Jnl_ Export Error Text$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payment Jnl_ Export Error Text]`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Document No.`, `Journal Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Journal Line No.` | Integer |  | Günlük satırı numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Error Text` | Text | 250 | Hata metni | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Additional Information` | Text | 250 | Ek bilgi | 7 |
| `Support URL` | Text | 250 | Destek bağlantısı | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Gen. Journal Batch`](01-finans.md#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
