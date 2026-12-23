# İnsan Kaynakları Modülü

[← Ana sayfa](../README.md) · 27 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Employee`](#employee) | Çalışan kartı | 83 |
| [`Employee Ledger Entry`](#employee-ledger-entry) | Çalışan hareketleri (masraf ve avans carisi) | 64 |
| [`Detailed Employee Ledger Entry`](#detailed-employee-ledger-entry) | Çalışan hareketlerinin ayrıntısı | 30 |
| [`Employee Posting Group`](#employee-posting-group) | Çalışan muhasebe grupları | 10 |
| [`Alternative Address`](#alternative-address) | Çalışanların alternatif adresleri | 14 |
| [`Employee Absence`](#employee-absence) | Çalışan devamsızlıkları (izin, rapor) | 11 |
| [`Cause of Absence`](#cause-of-absence) | Devamsızlık nedenleri | 8 |
| [`Employee Qualification`](#employee-qualification) | Çalışanların yeterlilikleri | 13 |
| [`Qualification`](#qualification) | Yeterlilik tanımları | 3 |
| [`Employee Relative`](#employee-relative) | Çalışanların yakınları | 10 |
| [`Relative`](#relative) | Yakınlık tanımları | 2 |
| [`Misc. Article`](#misc-article) | Zimmet türleri (telefon, araç, anahtar) | 2 |
| [`Misc. Article Information`](#misc-article-information) | Çalışana verilen zimmetler | 9 |
| [`Confidential`](#confidential) | Gizli bilgi türleri | 2 |
| [`Confidential Information`](#confidential-information) | Çalışanların gizli bilgileri | 5 |
| [`Employment Contract`](#employment-contract) | İş sözleşmesi türleri | 3 |
| [`Cause of Inactivity`](#cause-of-inactivity) | Pasiflik nedenleri | 2 |
| [`Grounds for Termination`](#grounds-for-termination) | İşten çıkış nedenleri | 2 |
| [`Employee Statistics Group`](#employee-statistics-group) | Çalışan istatistik grupları | 2 |
| [`Union`](#union) | Sendikalar | 14 |
| [`Human Resource Unit of Measure`](#human-resource-unit-of-measure) | Devamsızlık ölçü birimleri | 2 |
| [`Human Resource Comment Line`](#human-resource-comment-line) | İnsan kaynakları yorumları | 8 |
| [`Human Resources Setup`](#human-resources-setup) | İnsan kaynakları kurulumu (tek satır) | 6 |
| [`Employee Templ.`](#employee-templ) | Yeni çalışan açarken kullanılan şablonlar | 19 |
| [`Alt. Employee Posting Group`](#alt-employee-posting-group) | Çalışan grubunun yerine kullanılabilecek gruplar | 2 |
| [`Nationality`](#nationality) | Uyruk tanımları | 2 |
| [`HR Confidential Comment Line`](#hr-confidential-comment-line) | Gizli bilgilerin yorumları | 7 |

## Employee

Çalışan kartı

> Tablo numarası 5200. SQL adı: Business Central'da `[ŞİRKET ADI$Employee$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Employee]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Çalışan numarası | 1 |
| `First Name` | Text | 30 | Ad | 2 |
| `Middle Name` | Text | 30 | İkinci ad | 3 |
| `Last Name` | Text | 30 | Soyadı | 4 |
| `Initials` | Text | 30 | Baş harfler | 5 |
| `Job Title` | Text | 30 | Görev unvanı | 6 |
| `Search Name` | Code | 250 | Arama adı | 7 |
| `Address` | Text | 100 | Adres | 8 |
| `Address 2` | Text | 50 | Adresin devamı | 9 |
| `City` | Text | 30 | İl/ilçe | 10 |
| `Post Code` | Code | 20 | Posta kodu | 11 |
| `County` | Text | 30 | Bölge/eyalet | 12 |
| `Phone No.` | Text | 30 | Telefon | 13 |
| `Mobile Phone No.` | Text | 30 | Cep telefonu | 14 |
| `E-Mail` | Text | 80 | E-posta | 15 |
| `Alt. Address Code` | Code | 10 | Alternatif adres kodu | 16 |
| `Alt. Address Start Date` | Date |  | Alternatif adres başlangıcı | 17 |
| `Alt. Address End Date` | Date |  | Alternatif adres bitişi | 18 |
| `Birth Date` | Date |  | Doğum tarihi | 20 |
| `Social Security No.` | Text | 30 | Sosyal güvenlik numarası | 21 |
| `Union Code` | Code | 10 | Sendika kodu | 22 |
| `Union Membership No.` | Text | 30 | Sendika üyelik numarası | 23 |
| `Gender` | Enum |  | Cinsiyet (0 boş, 1 Kadın, 2 Erkek, 3 İkili olmayan, 4 Kendi tanımladığı, 5 Belirtmek istemiyor) | 24 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 25 |
| `Manager No.` | Code | 20 | Yöneticinin çalışan numarası | 26 |
| `Emplymt. Contract Code` | Code | 10 | İş sözleşmesi kodu | 27 |
| `Statistics Group Code` | Code | 10 | İstatistik grubu kodu | 28 |
| `Employment Date` | Date |  | İşe giriş tarihi | 29 |
| `Status` | Enum |  | Durum (0 Etkin, 1 Etkin değil, 2 İşten çıktı) | 31 |
| `Inactive Date` | Date |  | Pasif olduğu tarih | 32 |
| `Cause of Inactivity Code` | Code | 10 | Pasiflik nedeni kodu | 33 |
| `Termination Date` | Date |  | İşten çıkış tarihi | 34 |
| `Grounds for Term. Code` | Code | 10 | İşten çıkış nedeni kodu | 35 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 36 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 37 |
| `Resource No.` | Code | 20 | Kaynak numarası | 38 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Human Resource Comment Line | 39 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 40 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 41 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 42 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 43 |
| `Cause of Absence Filter` | Code | 10 | Devamsızlık nedeni süzgeci; FlowFilter, SQL'de yok | 44 |
| `Total Absence (Base)` | Decimal |  | Toplam devamsızlık (temel birimde); FlowField, SQL'de yok, kaynağı Employee Absence | 45 |
| `Extension` | Text | 30 | Dahili telefon | 46 |
| `Employee No. Filter` | Code | 20 | Çalışan numarası süzgeci; FlowFilter, SQL'de yok | 47 |
| `Pager` | Text | 30 | Çağrı cihazı | 48 |
| `Fax No.` | Text | 30 | Faks | 49 |
| `Company E-Mail` | Text | 80 | Şirket e-postası | 50 |
| `Title` | Text | 30 | Unvan | 51 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 52 |
| `No. Series` | Code | 20 | Numara serisi | 53 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 54 |
| `Employee Posting Group` | Code | 20 | Çalışan muhasebe grubu | 55 |
| `Bank Branch No.` | Text | 20 | Banka şube kodu | 56 |
| `Bank Account No.` | Text | 30 | Banka hesap numarası | 57 |
| `IBAN` | Code | 50 | IBAN | 58 |
| `Balance` | Decimal |  | Bakiye; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 59 |
| `SWIFT Code` | Code | 20 | SWIFT kodu | 60 |
| `Balance (LCY)` | Decimal |  | Bakiye, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 70 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 75 |
| `Application Method` | Enum |  | Kapama yöntemi (0 Elle, 1 En eskiyi kapat) | 80 |
| `Currency Filter` | Code | 10 | Para birimi süzgeci; FlowFilter, SQL'de yok | 90 |
| `Engagement Type` | Enum |  | Çalışma ilişkisi türü (0 Tam zamanlı, 1 Yarı zamanlı, 2 Geçici) | 100 |
| `Collective Bargain. Agmt. Info` | Boolean |  | Toplu iş sözleşmesi bilgisi | 101 |
| `Board Member` | Boolean |  | Yönetim kurulu üyesi | 102 |
| `Manager Role` | Boolean |  | Yöneticilik görevi | 103 |
| `Payroll` | Decimal |  | Bordro ücreti | 104 |
| `Payroll Currency Code` | Code | 10 | Bordro para birimi kodu | 105 |
| `Payroll (LCY)` | Decimal |  | Bordro ücreti, yerel para biriminde | 106 |
| `Payroll Currency Factor` | Decimal |  | Bordro kur çarpanı | 107 |
| `Nationality` | Code | 20 | Uyruk | 108 |
| `Working Type` | Enum |  | Çalışma biçimi (0 Hafta, 1 Ay, 2 Yıl) | 109 |
| `Working Hours` | Decimal |  | Çalışma saati | 110 |
| `Image` | Media |  | Resim (medya) | 140 |
| `Privacy Blocked` | Boolean |  | Gizlilik nedeniyle bloke | 150 |
| `Allow Multiple Posting Groups` | Boolean |  | Birden çok muhasebe grubuna izin ver | 175 |
| `Cost Center Code` | Code | 20 | Maliyet merkezi kodu | 1100 |
| `Cost Object Code` | Code | 20 | Maliyet nesnesi kodu | 1101 |
| `Is Expense User` | Boolean |  | Masraf kullanıcısı mı; FlowField, SQL'de yok, kaynağı Expense User; Expense Agent eklentisi | 7100 |
| `Travel Request SystemId Filter` | Guid |  | Seyahat talebinin SystemId değeri süzgeci; FlowFilter, SQL'de yok; Expense Agent eklentisi | 7101 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Withholding Certificate No.` | Code | 20 | Stopaj belgesi numarası; Withholding Tax eklentisi | 6785 |
| `Withholding Tax Exempt` | Boolean |  | Stopajdan muaf; Withholding Tax eklentisi | 6787 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Alt. Address Code` | [`Alternative Address`](#alternative-address) | Code ile eşleşir; Employee No. = No. |
| `Union Code` | [`Union`](#union) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Manager No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Emplymt. Contract Code` | [`Employment Contract`](#employment-contract) | Code ile eşleşir |
| `Statistics Group Code` | [`Employee Statistics Group`](#employee-statistics-group) | Code ile eşleşir |
| `Cause of Inactivity Code` | [`Cause of Inactivity`](#cause-of-inactivity) | Code ile eşleşir |
| `Grounds for Term. Code` | [`Grounds for Termination`](#grounds-for-termination) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Resource No.` | [`Resource`](12-proje-kaynak.md#resource) | No. ile eşleşir |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Code ile eşleşir |
| `SWIFT Code` | [`SWIFT Code`](04-banka-odeme.md#swift-code) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Payroll Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Nationality` | [`Nationality`](#nationality) | Code ile eşleşir |
| `Cost Center Code` | [`Cost Center`](18-maliyet-nakit.md#cost-center) | Code ile eşleşir |
| `Cost Object Code` | [`Cost Object`](18-maliyet-nakit.md#cost-object) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |

## Employee Ledger Entry

Çalışan hareketleri (masraf ve avans carisi)

> Tablo numarası 5222. SQL adı: Business Central'da `[ŞİRKET ADI$Employee Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Employee Ledger Entry]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Employee No.` | Code | 20 | Çalışan numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 13 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 14 |
| `Original Amt. (LCY)` | Decimal |  | İlk tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 15 |
| `Remaining Amt. (LCY)` | Decimal |  | Kalan tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 16 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 17 |
| `Employee Posting Group` | Code | 20 | Çalışan muhasebe grubu | 22 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 23 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 24 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 25 |
| `User ID` | Code | 50 | Kullanıcı | 27 |
| `Source Code` | Code | 10 | Kaynak kodu | 28 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 34 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 35 |
| `Open` | Boolean |  | Açık mı | 36 |
| `Positive` | Boolean |  | Artı tutarlı mı | 43 |
| `Closed by Entry No.` | Integer |  | Kapatan kaydın numarası | 44 |
| `Closed at Date` | Date |  | Kapanma tarihi | 45 |
| `Closed by Amount` | Decimal |  | Kapatılan tutar | 46 |
| `Applies-to ID` | Code | 50 | Kapama işareti (aynı değeri taşıyan kayıtlar birlikte kapatılır) | 47 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 48 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 49 |
| `Reason Code` | Code | 10 | Neden kodu | 50 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 51 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 52 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 53 |
| `Closed by Amount (LCY)` | Decimal |  | Kapatılan tutar, yerel para biriminde | 54 |
| `Debit Amount` | Decimal |  | Borç tutarı; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 58 |
| `Credit Amount` | Decimal |  | Alacak tutarı; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 59 |
| `Debit Amount (LCY)` | Decimal |  | Borç tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 60 |
| `Credit Amount (LCY)` | Decimal |  | Alacak tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 61 |
| `No. Series` | Code | 20 | Numara serisi | 64 |
| `Closed by Currency Code` | Code | 10 | Kapatan kaydın para birimi | 65 |
| `Closed by Currency Amount` | Decimal |  | Kapatan kaydın para biriminde tutar | 66 |
| `Adjusted Currency Factor` | Decimal |  | Değerlenmiş kur çarpanı | 73 |
| `Original Currency Factor` | Decimal |  | İlk kur çarpanı | 74 |
| `Original Amount` | Decimal |  | İlk tutar; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 75 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 76 |
| `Amount to Apply` | Decimal |  | Kapatılacak tutar | 84 |
| `Applying Entry` | Boolean |  | Kapatmayı yapan kayıt | 86 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 87 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 88 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 89 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 95 |
| `Creditor No.` | Code | 20 | Alacaklı numarası | 170 |
| `Payment Reference` | Code | 50 | Ödeme referansı | 171 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 172 |
| `Message to Recipient` | Text | 140 | Alıcıya mesaj | 289 |
| `Exported to Payment File` | Boolean |  | Ödeme dosyasına aktarıldı | 290 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Withholding Tax Amount` | Decimal |  | Stopaj tutarı; Withholding Tax eklentisi | 6784 |
| `Withholding Tax Base Amount` | Decimal |  | Stopaj matrahı; Withholding Tax eklentisi | 6785 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Closed by Entry No.` | [`Employee Ledger Entry`](#employee-ledger-entry) | Entry No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Closed by Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Reversed by Entry No.` | [`Employee Ledger Entry`](#employee-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Employee Ledger Entry`](#employee-ledger-entry) | Entry No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Detailed Employee Ledger Entry

Çalışan hareketlerinin ayrıntısı

> Tablo numarası 5223. SQL adı: Business Central'da `[ŞİRKET ADI$Detailed Employee Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Detailed Employee Ledger Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Employee Ledger Entry No.` | Integer |  | Çalışan hareketi numarası | 2 |
| `Entry Type` | Enum |  | Hareket türü | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Amount` | Decimal |  | Tutar | 7 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 8 |
| `Employee No.` | Code | 20 | Çalışan numarası | 9 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 10 |
| `User ID` | Code | 50 | Kullanıcı | 11 |
| `Source Code` | Code | 10 | Kaynak kodu | 12 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 13 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 14 |
| `Reason Code` | Code | 10 | Neden kodu | 15 |
| `Debit Amount` | Decimal |  | Borç tutarı | 16 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 17 |
| `Debit Amount (LCY)` | Decimal |  | Borç tutarı, yerel para biriminde | 18 |
| `Credit Amount (LCY)` | Decimal |  | Alacak tutarı, yerel para biriminde | 19 |
| `Initial Entry Global Dim. 1` | Code | 20 | İlk kaydın 1. genel boyutu | 21 |
| `Initial Entry Global Dim. 2` | Code | 20 | İlk kaydın 2. genel boyutu | 22 |
| `Initial Document Type` | Enum |  | İlk kaydın belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 35 |
| `Applied Empl. Ledger Entry No.` | Integer |  | Kapatılan çalışan hareketi numarası | 36 |
| `Unapplied` | Boolean |  | Kapaması geri alındı | 37 |
| `Unapplied by Entry No.` | Integer |  | Kapamayı geri alan kaydın numarası | 38 |
| `Application No.` | Integer |  | Kapama numarası | 42 |
| `Ledger Entry Amount` | Boolean |  | Ana hareketin tutarına dahil mi | 43 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 44 |
| `Exch. Rate Adjmt. Reg. No.` | Integer |  | Kur değerleme defteri numarası | 45 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 95 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee Ledger Entry No.` | [`Employee Ledger Entry`](#employee-ledger-entry) | Entry No. ile eşleşir |
| `Employee No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Initial Entry Global Dim. 1` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Initial Entry Global Dim. 2` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Unapplied by Entry No.` | [`Detailed Employee Ledger Entry`](#detailed-employee-ledger-entry) | Entry No. ile eşleşir |
| `Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Code ile eşleşir |
| `Exch. Rate Adjmt. Reg. No.` | [`Exch. Rate Adjmt. Reg.`](01-finans.md#exch-rate-adjmt-reg) | No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |

## Employee Posting Group

Çalışan muhasebe grupları

> Tablo numarası 5221. SQL adı: Business Central'da `[ŞİRKET ADI$Employee Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Employee Posting Group]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Payables Account` | Code | 20 | Borçlar hesabı | 2 |
| `Debit Curr. Appln. Rndg. Acc.` | Code | 20 | Kur kapama yuvarlaması borç hesabı | 10 |
| `Credit Curr. Appln. Rndg. Acc.` | Code | 20 | Kur kapama yuvarlaması alacak hesabı | 11 |
| `Debit Rounding Account` | Code | 20 | Yuvarlama borç hesabı | 12 |
| `Credit Rounding Account` | Code | 20 | Yuvarlama alacak hesabı | 13 |
| `Expense Report Payable Account` | Code | 20 | Masraf raporu borç hesabı; Expense Agent eklentisi | 6500 |
| `Exp. Report Prepayment Account` | Code | 20 | Masraf avansı hesabı; Expense Agent eklentisi | 6501 |
| `Expense Payable Bank Paid Acc.` | Code | 20 | Bankadan ödenen masraf borcu hesabı; Expense Agent eklentisi | 6502 |
| `Expense Payable Card Paid Acc.` | Code | 20 | Kartla ödenen masraf borcu hesabı; Expense Agent eklentisi | 6503 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Payables Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Debit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Credit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Debit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Credit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Expense Report Payable Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Exp. Report Prepayment Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Expense Payable Bank Paid Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Expense Payable Card Paid Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Alternative Address

Çalışanların alternatif adresleri

> Tablo numarası 5201. SQL adı: Business Central'da `[ŞİRKET ADI$Alternative Address$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Alternative Address]`.

**Birincil anahtar:** `Employee No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Employee No.` | Code | 20 | Çalışan numarası | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Post Code` | Code | 20 | Posta kodu | 8 |
| `County` | Text | 30 | Bölge/eyalet | 9 |
| `Phone No.` | Text | 30 | Telefon | 10 |
| `Fax No.` | Text | 30 | Faks | 11 |
| `E-Mail` | Text | 80 | E-posta | 12 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Human Resource Comment Line | 13 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | No. ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Employee Absence

Çalışan devamsızlıkları (izin, rapor)

> Tablo numarası 5207. SQL adı: Business Central'da `[ŞİRKET ADI$Employee Absence$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Employee Absence]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Employee No.` | Code | 20 | Çalışan numarası | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `From Date` | Date |  | Başlangıç tarihi | 3 |
| `To Date` | Date |  | Bitiş tarihi | 4 |
| `Cause of Absence Code` | Code | 10 | Devamsızlık nedeni kodu | 5 |
| `Description` | Text | 100 | Açıklama | 6 |
| `Quantity` | Decimal |  | Miktar | 7 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 8 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Human Resource Comment Line | 11 |
| `Quantity (Base)` | Decimal |  | Miktar (temel birimde) | 12 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Cause of Absence Code` | [`Cause of Absence`](#cause-of-absence) | Code ile eşleşir |
| `Unit of Measure Code` | [`Human Resource Unit of Measure`](#human-resource-unit-of-measure) | Code ile eşleşir |

## Cause of Absence

Devamsızlık nedenleri

> Tablo numarası 5206. SQL adı: Business Central'da `[ŞİRKET ADI$Cause of Absence$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cause of Absence]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Unit of Measure Code` | Code | 10 | Ölçü birimi kodu | 3 |
| `Total Absence (Base)` | Decimal |  | Toplam devamsızlık (temel birimde); FlowField, SQL'de yok, kaynağı Employee Absence | 4 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 5 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 6 |
| `Employee No. Filter` | Code | 20 | Çalışan numarası süzgeci; FlowFilter, SQL'de yok | 7 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Unit of Measure Code` | [`Human Resource Unit of Measure`](#human-resource-unit-of-measure) | Code ile eşleşir |

## Employee Qualification

Çalışanların yeterlilikleri

> Tablo numarası 5203. SQL adı: Business Central'da `[ŞİRKET ADI$Employee Qualification$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Employee Qualification]`.

**Birincil anahtar:** `Employee No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Employee No.` | Code | 20 | Çalışan numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Qualification Code` | Code | 10 | Yeterlilik kodu | 3 |
| `From Date` | Date |  | Başlangıç tarihi | 4 |
| `To Date` | Date |  | Bitiş tarihi | 5 |
| `Type` | Option |  | Tür (0 boş, 1 İç, 2 Dış, 3 Önceki görev) | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Institution/Company` | Text | 100 | Kurum/şirket | 8 |
| `Cost` | Decimal |  | Maliyet | 9 |
| `Course Grade` | Text | 50 | Kurs notu | 10 |
| `Employee Status` | Enum |  | Çalışanın durumu (0 Etkin, 1 Etkin değil, 2 İşten çıktı) | 11 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Human Resource Comment Line | 12 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 13 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Qualification Code` | [`Qualification`](#qualification) | Code ile eşleşir |

## Qualification

Yeterlilik tanımları

> Tablo numarası 5202. SQL adı: Business Central'da `[ŞİRKET ADI$Qualification$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Qualification]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Qualified Employees` | Boolean |  | Bu yeterliliğe sahip çalışan var; FlowField, SQL'de yok, kaynağı Employee Qualification | 3 |

## Employee Relative

Çalışanların yakınları

> Tablo numarası 5205. SQL adı: Business Central'da `[ŞİRKET ADI$Employee Relative$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Employee Relative]`.

**Birincil anahtar:** `Employee No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Employee No.` | Code | 20 | Çalışan numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Relative Code` | Code | 10 | Yakınlık kodu | 3 |
| `First Name` | Text | 30 | Ad | 4 |
| `Middle Name` | Text | 30 | İkinci ad | 5 |
| `Last Name` | Text | 30 | Soyadı | 6 |
| `Birth Date` | Date |  | Doğum tarihi | 7 |
| `Phone No.` | Text | 30 | Telefon | 8 |
| `Relative's Employee No.` | Code | 20 | Yakınının çalışan numarası | 9 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Human Resource Comment Line | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Relative Code` | [`Relative`](#relative) | Code ile eşleşir |
| `Relative's Employee No.` | [`Employee`](#employee) | No. ile eşleşir |

## Relative

Yakınlık tanımları

> Tablo numarası 5204. SQL adı: Business Central'da `[ŞİRKET ADI$Relative$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Relative]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Misc. Article

Zimmet türleri (telefon, araç, anahtar)

> Tablo numarası 5213. SQL adı: Business Central'da `[ŞİRKET ADI$Misc_ Article$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Misc_ Article]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Misc. Article Information

Çalışana verilen zimmetler

> Tablo numarası 5214. SQL adı: Business Central'da `[ŞİRKET ADI$Misc_ Article Information$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Misc_ Article Information]`.

**Birincil anahtar:** `Employee No.`, `Misc. Article Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Employee No.` | Code | 20 | Çalışan numarası | 1 |
| `Misc. Article Code` | Code | 10 | Zimmet türü kodu | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `From Date` | Date |  | Başlangıç tarihi | 5 |
| `To Date` | Date |  | Bitiş tarihi | 6 |
| `In Use` | Boolean |  | Kullanımda | 7 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Human Resource Comment Line | 8 |
| `Serial No.` | Text | 50 | Seri numarası | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Misc. Article Code` | [`Misc. Article`](#misc-article) | Code ile eşleşir |

## Confidential

Gizli bilgi türleri

> Tablo numarası 5215. SQL adı: Business Central'da `[ŞİRKET ADI$Confidential$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Confidential]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Confidential Information

Çalışanların gizli bilgileri

> Tablo numarası 5216. SQL adı: Business Central'da `[ŞİRKET ADI$Confidential Information$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Confidential Information]`.

**Birincil anahtar:** `Employee No.`, `Confidential Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Employee No.` | Code | 20 | Çalışan numarası | 1 |
| `Confidential Code` | Code | 10 | Gizli bilgi kodu | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı HR Confidential Comment Line | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Confidential Code` | [`Confidential`](#confidential) | Code ile eşleşir |

## Employment Contract

İş sözleşmesi türleri

> Tablo numarası 5211. SQL adı: Business Central'da `[ŞİRKET ADI$Employment Contract$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Employment Contract]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `No. of Contracts` | Integer |  | Sözleşme sayısı; FlowField, SQL'de yok, kaynağı Employee | 3 |

## Cause of Inactivity

Pasiflik nedenleri

> Tablo numarası 5210. SQL adı: Business Central'da `[ŞİRKET ADI$Cause of Inactivity$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cause of Inactivity]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Grounds for Termination

İşten çıkış nedenleri

> Tablo numarası 5217. SQL adı: Business Central'da `[ŞİRKET ADI$Grounds for Termination$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Grounds for Termination]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Employee Statistics Group

Çalışan istatistik grupları

> Tablo numarası 5212. SQL adı: Business Central'da `[ŞİRKET ADI$Employee Statistics Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Employee Statistics Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## Union

Sendikalar

> Tablo numarası 5209. SQL adı: Business Central'da `[ŞİRKET ADI$Union$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Union]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Address` | Text | 100 | Adres | 3 |
| `Post Code` | Code | 20 | Posta kodu | 4 |
| `City` | Text | 30 | İl/ilçe | 5 |
| `Phone No.` | Text | 30 | Telefon | 6 |
| `No. of Members Employed` | Integer |  | Çalışan üye sayısı; FlowField, SQL'de yok, kaynağı Employee | 7 |
| `Name 2` | Text | 50 | Adın devamı | 8 |
| `Address 2` | Text | 50 | Adresin devamı | 9 |
| `County` | Text | 30 | Bölge/eyalet | 10 |
| `Fax No.` | Text | 30 | Faks | 11 |
| `E-Mail` | Text | 80 | E-posta | 12 |
| `Home Page` | Text | 255 | Web sitesi | 13 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 14 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |

## Human Resource Unit of Measure

Devamsızlık ölçü birimleri

> Tablo numarası 5220. SQL adı: Business Central'da `[ŞİRKET ADI$Human Resource Unit of Measure$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Human Resource Unit of Measure]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Qty. per Unit of Measure` | Decimal |  | Ölçü birimindeki temel miktar | 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |

## Human Resource Comment Line

İnsan kaynakları yorumları

> Tablo numarası 5208. SQL adı: Business Central'da `[ŞİRKET ADI$Human Resource Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Human Resource Comment Line]`.

**Birincil anahtar:** `Table Name`, `No.`, `Table Line No.`, `Alternative Address Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Enum |  | Yorumun ait olduğu tablo (0 Çalışan, 1 Alternatif adres, 2 Çalışan yeterliliği, 3 Çalışan yakını, 4 Çalışan devamsızlığı, 5 Zimmet bilgisi, 6 Gizli bilgi) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Table Line No.` | Integer |  | Tablodaki satır numarası | 3 |
| `Alternative Address Code` | Code | 10 | Alternatif adres kodu | 4 |
| `Line No.` | Integer |  | Satır numarası | 6 |
| `Date` | Date |  | Tarih | 7 |
| `Code` | Code | 10 | Kod | 8 |
| `Comment` | Text | 80 | Yorum | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Employee`](#employee) | No. ile eşleşir; Table Name = Employee iken |
| `No.` | [`Alternative Address`](#alternative-address) | Employee No. ile eşleşir; Table Name = Alternative Address iken |
| `No.` | [`Employee Qualification`](#employee-qualification) | Employee No. ile eşleşir; Table Name = Employee Qualification iken |
| `No.` | [`Misc. Article Information`](#misc-article-information) | Employee No. ile eşleşir; Table Name = Misc. Article Information iken |
| `No.` | [`Confidential Information`](#confidential-information) | Employee No. ile eşleşir; Table Name = Confidential Information iken |
| `No.` | [`Employee Absence`](#employee-absence) | Employee No. ile eşleşir; Table Name = Employee Absence iken |
| `No.` | [`Employee Relative`](#employee-relative) | Employee No. ile eşleşir; Table Name = Employee Relative iken |
| `Alternative Address Code` | [`Alternative Address`](#alternative-address) | Code ile eşleşir; Employee No. = No.; Table Name = Alternative Address iken |

## Human Resources Setup

İnsan kaynakları kurulumu (tek satır)

> Tablo numarası 5218. SQL adı: Business Central'da `[ŞİRKET ADI$Human Resources Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Human Resources Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Employee Nos.` | Code | 20 | Çalışan numara serisi | 2 |
| `Base Unit of Measure` | Code | 10 | Temel ölçü birimi | 3 |
| `Automatically Create Resource` | Boolean |  | Kaynak kartını kendiliğinden oluştur | 4 |
| `Allow Multiple Posting Groups` | Boolean |  | Birden çok muhasebe grubuna izin ver | 175 |
| `Check Multiple Posting Groups` | Enum |  | Birden çok muhasebe grubunu denetle | 176 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Base Unit of Measure` | [`Human Resource Unit of Measure`](#human-resource-unit-of-measure) | Code ile eşleşir |

## Employee Templ.

Yeni çalışan açarken kullanılan şablonlar

> Tablo numarası 1384. SQL adı: Business Central'da `[ŞİRKET ADI$Employee Templ_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Employee Templ_]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `City` | Text | 30 | İl/ilçe | 10 |
| `Post Code` | Code | 20 | Posta kodu | 11 |
| `County` | Text | 30 | Bölge/eyalet | 12 |
| `Gender` | Enum |  | Cinsiyet (0 boş, 1 Kadın, 2 Erkek, 3 İkili olmayan, 4 Kendi tanımladığı, 5 Belirtmek istemiyor) | 24 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 25 |
| `Manager No.` | Code | 20 | Yöneticinin çalışan numarası | 26 |
| `Emplymt. Contract Code` | Code | 10 | İş sözleşmesi kodu | 27 |
| `Statistics Group Code` | Code | 10 | İstatistik grubu kodu | 28 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 36 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 37 |
| `Company E-Mail` | Text | 80 | Şirket e-postası | 50 |
| `No. Series` | Code | 20 | Numara serisi | 53 |
| `Employee Posting Group` | Code | 20 | Çalışan muhasebe grubu | 55 |
| `Application Method` | Enum |  | Kapama yöntemi (0 Elle, 1 En eskiyi kapat) | 80 |
| `Allow Multiple Posting Groups` | Boolean |  | Birden çok muhasebe grubuna izin ver | 175 |
| `Cost Center Code` | Code | 20 | Maliyet merkezi kodu | 1100 |
| `Cost Object Code` | Code | 20 | Maliyet nesnesi kodu | 1101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Manager No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Emplymt. Contract Code` | [`Employment Contract`](#employment-contract) | Code ile eşleşir |
| `Statistics Group Code` | [`Employee Statistics Group`](#employee-statistics-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Code ile eşleşir |
| `Cost Center Code` | [`Cost Center`](18-maliyet-nakit.md#cost-center) | Code ile eşleşir |
| `Cost Object Code` | [`Cost Object`](18-maliyet-nakit.md#cost-object) | Code ile eşleşir |

## Alt. Employee Posting Group

Çalışan grubunun yerine kullanılabilecek gruplar

> Tablo numarası 962. SQL adı: Business Central'da `[ŞİRKET ADI$Alt_ Employee Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Alt_ Employee Posting Group]`.

**Birincil anahtar:** `Employee Posting Group`, `Alt. Employee Posting Group`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Employee Posting Group` | Code | 20 | Çalışan muhasebe grubu | 1 |
| `Alt. Employee Posting Group` | Code | 20 | Alternatif çalışan muhasebe grubu | 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Code ile eşleşir |
| `Alt. Employee Posting Group` | [`Employee Posting Group`](#employee-posting-group) | Code ile eşleşir |

## Nationality

Uyruk tanımları

> Tablo numarası 5226. SQL adı: Business Central'da `[ŞİRKET ADI$Nationality$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Nationality]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |

## HR Confidential Comment Line

Gizli bilgilerin yorumları

> Tablo numarası 5219. SQL adı: Business Central'da `[ŞİRKET ADI$HR Confidential Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$HR Confidential Comment Line]`.

**Birincil anahtar:** `Table Name`, `No.`, `Code`, `Table Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table Name` | Option |  | Tablo adı | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Code` | Code | 10 | Kod | 3 |
| `Table Line No.` | Integer |  | Tablodaki satır numarası | 4 |
| `Line No.` | Integer |  | Satır numarası | 6 |
| `Date` | Date |  | Tarih | 7 |
| `Comment` | Text | 80 | Yorum | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Employee`](#employee) | No. ile eşleşir |
| `Code` | [`Confidential`](#confidential) | Code ile eşleşir |
