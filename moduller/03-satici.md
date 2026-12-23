# Satıcı ve Borçlar Modülü

[← Ana sayfa](../README.md) · 10 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Vendor`](#vendor) | Satıcı (tedarikçi) kartı | 162 |
| [`Vendor Ledger Entry`](#vendor-ledger-entry) | Satıcı hareketleri (cari hareket) | 93 |
| [`Detailed Vendor Ledg. Entry`](#detailed-vendor-ledg-entry) | Satıcı hareketlerinin ayrıntısı: ilk tutar, kapama, kur farkı, iskonto | 40 |
| [`Vendor Posting Group`](#vendor-posting-group) | Satıcı muhasebe grupları ve borç hesapları | 14 |
| [`Alt. Vendor Posting Group`](#alt-vendor-posting-group) | Satıcı grubunun yerine kullanılabilecek gruplar | 2 |
| [`Vendor Bank Account`](#vendor-bank-account) | Satıcıların banka hesapları | 26 |
| [`Order Address`](#order-address) | Satıcıların sipariş adresleri | 18 |
| [`Remit Address`](#remit-address) | Satıcıların ödeme gönderilecek adresleri | 16 |
| [`Vendor Invoice Disc.`](#vendor-invoice-disc) | Satıcı fatura iskontosu koşulları | 5 |
| [`Vendor Templ.`](#vendor-templ) | Yeni satıcı açarken kullanılan şablonlar | 67 |

## Vendor

Satıcı (tedarikçi) kartı

> Tablo numarası 23. SQL adı: Business Central'da `[ŞİRKET ADI$Vendor$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Vendor]`.

> Bakiye (`Balance (LCY)`) FlowField'dır, SQL'de sütunu yoktur. `Detailed Vendor Ledg. Entry` tablosundaki `Amount (LCY)` toplanır; ekranda ters işaretle gösterilir.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`; Subcontracting `$1f32a50d-0057-4b95-b5df-cc04d7e89470`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Satıcı numarası | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Search Name` | Code | 100 | Arama adı | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Contact` | Text | 100 | İlgili kişi | 8 |
| `Phone No.` | Text | 30 | Telefon | 9 |
| `Telex No.` | Text | 20 | Teleks | 10 |
| `Our Account No.` | Text | 20 | Karşı taraftaki hesap numaramız | 14 |
| `Territory Code` | Code | 10 | Satış bölgesi kodu | 15 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 16 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 17 |
| `Budgeted Amount` | Decimal |  | Bütçelenen tutar | 19 |
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 21 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 22 |
| `Language Code` | Code | 10 | Dil kodu | 24 |
| `Registration Number` | Text | 50 | Sicil numarası | 25 |
| `Statistics Group` | Integer |  | İstatistik grubu | 26 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 27 |
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 28 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 29 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 30 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 31 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 33 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 38 |
| `Blocked` | Enum |  | Bloke (0 boş, 1 Ödeme, 2 Hepsi) | 39 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 45 |
| `Priority` | Integer |  | Öncelik | 46 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 47 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 48 |
| `First Transaction Date` | Date |  | İlk işlem tarihi; FlowField, SQL'de yok, kaynağı Vendor Ledger Entry | 52 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 53 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 54 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 55 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 56 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 57 |
| `Balance` | Decimal |  | Bakiye; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 58 |
| `Balance (LCY)` | Decimal |  | Bakiye, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 59 |
| `Net Change` | Decimal |  | Dönem net değişimi; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 60 |
| `Net Change (LCY)` | Decimal |  | Dönem net değişimi, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 61 |
| `Purchases (LCY)` | Decimal |  | Alış tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Vendor Ledger Entry | 62 |
| `Inv. Discounts (LCY)` | Decimal |  | Fatura iskontoları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Vendor Ledger Entry | 64 |
| `Pmt. Discounts (LCY)` | Decimal |  | Peşin iskontoları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 65 |
| `Balance Due` | Decimal |  | Vadesi gelen bakiye; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 66 |
| `Balance Due (LCY)` | Decimal |  | Vadesi gelen bakiye, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 67 |
| `Payments` | Decimal |  | Ödemeler; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 69 |
| `Invoice Amounts` | Decimal |  | Fatura tutarları; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 70 |
| `Cr. Memo Amounts` | Decimal |  | Alacak dekontu tutarları; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 71 |
| `Finance Charge Memo Amounts` | Decimal |  | Gecikme faizi belgeleri tutarı; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 72 |
| `Payments (LCY)` | Decimal |  | Ödemeler, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 74 |
| `Inv. Amounts (LCY)` | Decimal |  | Fatura tutarları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 75 |
| `Cr. Memo Amounts (LCY)` | Decimal |  | Alacak dekontu tutarları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 76 |
| `Fin. Charge Memo Amounts (LCY)` | Decimal |  | Gecikme faizi belgeleri tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 77 |
| `Outstanding Orders` | Decimal |  | Açık sipariş tutarı; FlowField, SQL'de yok, kaynağı Purchase Line | 78 |
| `Amt. Rcd. Not Invoiced` | Decimal |  | Alınıp faturalanmayan tutar; FlowField, SQL'de yok, kaynağı Purchase Line | 79 |
| `Application Method` | Enum |  | Kapama yöntemi (0 Elle, 1 En eskiyi kapat) | 80 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 82 |
| `Fax No.` | Text | 30 | Faks | 84 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 85 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 86 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 88 |
| `GLN` | Code | 13 | Küresel konum numarası (GLN) | 90 |
| `Post Code` | Code | 20 | Posta kodu | 91 |
| `County` | Text | 30 | Bölge/eyalet | 92 |
| `EORI Number` | Text | 40 | EORI (gümrük) numarası | 93 |
| `Debit Amount` | Decimal |  | Borç tutarı; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 97 |
| `Credit Amount` | Decimal |  | Alacak tutarı; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 98 |
| `Debit Amount (LCY)` | Decimal |  | Borç tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 99 |
| `Credit Amount (LCY)` | Decimal |  | Alacak tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 100 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |
| `Reminder Amounts` | Decimal |  | İhtar tutarları; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 104 |
| `Reminder Amounts (LCY)` | Decimal |  | İhtar tutarları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 105 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 108 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 109 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 110 |
| `Currency Filter` | Code | 10 | Para birimi süzgeci; FlowFilter, SQL'de yok | 111 |
| `Outstanding Orders (LCY)` | Decimal |  | Açık sipariş tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Purchase Line | 113 |
| `Amt. Rcd. Not Invoiced (LCY)` | Decimal |  | Alınıp faturalanmayan tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Purchase Line | 114 |
| `Block Payment Tolerance` | Boolean |  | Ödeme toleransı uygulanmasın | 116 |
| `Pmt. Disc. Tolerance (LCY)` | Decimal |  | Peşin iskontosu toleransı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 117 |
| `Pmt. Tolerance (LCY)` | Decimal |  | Ödeme toleransı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 118 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 119 |
| `Refunds` | Decimal |  | Geri ödemeler; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 120 |
| `Refunds (LCY)` | Decimal |  | Geri ödemeler, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 121 |
| `Other Amounts` | Decimal |  | Diğer tutarlar; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 122 |
| `Other Amounts (LCY)` | Decimal |  | Diğer tutarlar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 123 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 124 |
| `Outstanding Invoices` | Decimal |  | Kaydedilmemiş fatura tutarı; FlowField, SQL'de yok, kaynağı Purchase Line | 125 |
| `Outstanding Invoices (LCY)` | Decimal |  | Kaydedilmemiş fatura tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Purchase Line | 126 |
| `Pay-to No. Of Archived Doc.` | Integer |  | Ödeme yapılacak satıcı: arşivlenen belge sayısı; FlowField, SQL'de yok, kaynağı Purchase Header Archive | 130 |
| `Buy-from No. Of Archived Doc.` | Integer |  | Sipariş verilen satıcı: arşivlenen belge sayısı; FlowField, SQL'de yok, kaynağı Purchase Header Archive | 131 |
| `Partner Type` | Enum |  | Taraf türü (0 boş, 1 Şirket, 2 Kişi) | 132 |
| `Intrastat Partner Type` | Enum |  | Intrastat taraf türü (0 boş, 1 Şirket, 2 Kişi) | 133 |
| `Exclude from Pmt. Practices` | Boolean |  | Ödeme uygulamaları raporu dışı | 134 |
| `Company Size Code` | Code | 20 | Şirket büyüklüğü kodu | 135 |
| `Image` | Media |  | Resim (medya) | 140 |
| `Privacy Blocked` | Boolean |  | Gizlilik nedeniyle bloke | 150 |
| `Disable Search by Name` | Boolean |  | Ada göre aramayı kapat | 160 |
| `Creditor No.` | Code | 20 | Alacaklı numarası | 170 |
| `Allow Multiple Posting Groups` | Boolean |  | Birden çok muhasebe grubuna izin ver | 175 |
| `Self-Billing Agreement` | Boolean |  | Kendi kendine faturalama anlaşması | 180 |
| `Self-Billing Invoice Nos.` | Code | 20 | Kendi kendine faturalama numara serisi | 181 |
| `Preferred Bank Account Code` | Code | 20 | Tercih edilen banka hesabı kodu | 288 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Cash Flow Payment Terms Code` | Code | 10 | Nakit akışı için ödeme koşulu kodu | 840 |
| `Primary Contact No.` | Code | 20 | Ana ilgili kişi numarası | 5049 |
| `Mobile Phone No.` | Text | 30 | Cep telefonu | 5061 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 5701 |
| `Lead Time Calculation` | DateFormula |  | Tedarik süresi formülü | 5790 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `No. of Pstd. Receipts` | Integer |  | Kaydedilmiş mal girişi sayısı; FlowField, SQL'de yok, kaynağı Purch. Rcpt. Header | 7177 |
| `No. of Pstd. Invoices` | Integer |  | Kaydedilmiş fatura sayısı; FlowField, SQL'de yok, kaynağı Purch. Inv. Header | 7178 |
| `No. of Pstd. Return Shipments` | Integer |  | Kaydedilmiş iade sevkiyatı sayısı; FlowField, SQL'de yok, kaynağı Return Shipment Header | 7179 |
| `No. of Pstd. Credit Memos` | Integer |  | Kaydedilmiş alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Purch. Cr. Memo Hdr. | 7180 |
| `Pay-to No. of Orders` | Integer |  | Ödeme yapılacak satıcı: sipariş sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7181 |
| `Pay-to No. of Invoices` | Integer |  | Ödeme yapılacak satıcı: fatura sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7182 |
| `Pay-to No. of Return Orders` | Integer |  | Ödeme yapılacak satıcı: iade siparişi sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7183 |
| `Pay-to No. of Credit Memos` | Integer |  | Ödeme yapılacak satıcı: alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7184 |
| `Pay-to No. of Pstd. Receipts` | Integer |  | Ödeme yapılacak satıcı: kaydedilmiş mal girişi sayısı; FlowField, SQL'de yok, kaynağı Purch. Rcpt. Header | 7185 |
| `Pay-to No. of Pstd. Invoices` | Integer |  | Ödeme yapılacak satıcı: kaydedilmiş fatura sayısı; FlowField, SQL'de yok, kaynağı Purch. Inv. Header | 7186 |
| `Pay-to No. of Pstd. Return S.` | Integer |  | Ödeme yapılacak satıcı: kaydedilmiş iade sevkiyatı sayısı; FlowField, SQL'de yok, kaynağı Return Shipment Header | 7187 |
| `Pay-to No. of Pstd. Cr. Memos` | Integer |  | Ödeme yapılacak satıcı: kaydedilmiş alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Purch. Cr. Memo Hdr. | 7188 |
| `No. of Quotes` | Integer |  | Teklif sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7189 |
| `No. of Blanket Orders` | Integer |  | Çerçeve sipariş sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7190 |
| `No. of Orders` | Integer |  | Sipariş sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7191 |
| `No. of Invoices` | Integer |  | Fatura sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7192 |
| `No. of Return Orders` | Integer |  | İade siparişi sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7193 |
| `No. of Credit Memos` | Integer |  | Alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7194 |
| `No. of Order Addresses` | Integer |  | Sipariş adresi sayısı; FlowField, SQL'de yok, kaynağı Order Address | 7195 |
| `Pay-to No. of Quotes` | Integer |  | Ödeme yapılacak satıcı: teklif sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7196 |
| `Pay-to No. of Blanket Orders` | Integer |  | Ödeme yapılacak satıcı: çerçeve sipariş sayısı; FlowField, SQL'de yok, kaynağı Purchase Header | 7197 |
| `No. of Incoming Documents` | Integer |  | Gelen belge sayısı; FlowField, SQL'de yok, kaynağı Incoming Document | 7198 |
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 7600 |
| `Document Sending Profile` | Code | 20 | Belge gönderme profili | 7601 |
| `Validate EU Vat Reg. No.` | Boolean |  | AB vergi numarasını doğrula | 7602 |
| `Copy Buy-from Add. to Qte From` | Enum |  | Tekliflerde satıcı adresi nereden kopyalansın (0 Şirket, 1 Kişi) | 7603 |
| `Currency Id` | Guid |  | Para birimi kaydının SystemId değeri | 8001 |
| `Payment Terms Id` | Guid |  | Ödeme koşulları kaydının SystemId değeri | 8002 |
| `Payment Method Id` | Guid |  | Ödeme yöntemi kaydının SystemId değeri | 8003 |
| `Over-Receipt Code` | Code | 20 | Fazla teslim alma kodu | 8510 |
| `Receipt on Invoice Policy` | Enum |  | Faturada mal girişi kuralı (0 Elle, 1 Otomatik) | 8551 |
| `Receive E-Document To` | Enum |  | Gelen e-belge neye dönüşsün; E-Document Core eklentisi | 6101 |
| `Use Reg. No. in E-Document` | Boolean |  | E-belgede sicil numarasını kullan; E-Document Core eklentisi | 6102 |
| `Vendor Contracts` | Integer |  | Satıcı sözleşmesi sayısı; FlowField, SQL'de yok, kaynağı Vendor Subscription Contract; Subscription Billing eklentisi | 8010 |
| `Sust. Cert. No.` | Code | 50 | Sürdürülebilirlik sertifikası numarası; Sustainability eklentisi | 6210 |
| `Sust. Cert. Name` | Text | 100 | Sürdürülebilirlik sertifikası adı; Sustainability eklentisi | 6211 |
| `Carbon Pricing Paid` | Boolean |  | Ödenmiş karbon bedeli; Sustainability eklentisi | 6212 |
| `Default Trans. Type` | Code | 10 | Varsayılan işlem türü (Intrastat); Intrastat Core eklentisi | 4810 |
| `Default Trans. Type - Return` | Code | 10 | İadede varsayılan işlem türü (Intrastat); Intrastat Core eklentisi | 4811 |
| `Def. Transport Method` | Code | 10 | Varsayılan taşıma yöntemi; Intrastat Core eklentisi | 4812 |
| `Subc. Location Code` | Code | 10 | Fasoncu lokasyonu kodu; Subcontracting eklentisi | 20515 |
| `Subc. Linked to Work Center` | Boolean |  | Fason iş merkezine bağlı; FlowField, SQL'de yok, kaynağı Work Center; Subcontracting eklentisi | 20516 |
| `Subc. Work Center No.` | Code | 20 | Fason iş merkezi numarası; Subcontracting eklentisi | 20517 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Withholding Tax Reg. ID` | Text | 20 | Stopaj sicil numarası; Withholding Tax eklentisi | 6789 |
| `Withholding Tax Liable` | Boolean |  | Stopaja tabi; Withholding Tax eklentisi | 6790 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](02-musteri.md#finance-charge-terms) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Invoice Disc. Code` | [`Vendor`](#vendor) | No. ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](#vendor) | No. ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Self-Billing Invoice Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Preferred Bank Account Code` | [`Vendor Bank Account`](#vendor-bank-account) | Code ile eşleşir; Vendor No. = No. |
| `Cash Flow Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Primary Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Code ile eşleşir |
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Code ile eşleşir |
| `Currency Id` | [`Currency`](01-finans.md#currency) | SystemId ile eşleşir |
| `Payment Terms Id` | [`Payment Terms`](02-musteri.md#payment-terms) | SystemId ile eşleşir |
| `Payment Method Id` | [`Payment Method`](04-banka-odeme.md#payment-method) | SystemId ile eşleşir |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Code ile eşleşir |
| `Sust. Cert. No.` | [`Sustainability Certificate`](27-surdurulebilirlik.md#sustainability-certificate) | No. ile eşleşir |
| `Default Trans. Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Default Trans. Type - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Def. Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Subc. Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Subc. Work Center No.` | [`Work Center`](10-uretim.md#work-center) | No. ile eşleşir; Subcontractor No. = No. |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |

## Vendor Ledger Entry

Satıcı hareketleri (cari hareket)

> Tablo numarası 25. SQL adı: Business Central'da `[ŞİRKET ADI$Vendor Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Vendor Ledger Entry]`.

> Satıcıya borç eksi, satıcıya ödeme artı tutardır.

> Tutar ve kalan tutar FlowField'dır. SQL'de `Detailed Vendor Ledg. Entry` tablosundan hesaplayın.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Payment Practices `$64977288-facd-4b48-aaaa-bb0e288edfb3`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Vendor Name` | Text | 100 | Satıcı adı | 8 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 13 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 14 |
| `Original Amt. (LCY)` | Decimal |  | İlk tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 15 |
| `Remaining Amt. (LCY)` | Decimal |  | Kalan tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 16 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 17 |
| `Purchase (LCY)` | Decimal |  | Alış tutarı, yerel para biriminde | 18 |
| `Inv. Discount (LCY)` | Decimal |  | Fatura iskontosu, yerel para biriminde | 20 |
| `Buy-from Vendor No.` | Code | 20 | Siparişin verildiği satıcı numarası | 21 |
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 22 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 23 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 24 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 25 |
| `User ID` | Code | 50 | Kullanıcı | 27 |
| `Source Code` | Code | 10 | Kaynak kodu | 28 |
| `On Hold` | Code | 3 | Beklemede işareti | 33 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 34 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 35 |
| `Open` | Boolean |  | Açık mı | 36 |
| `Due Date` | Date |  | Vade tarihi | 37 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 38 |
| `Original Pmt. Disc. Possible` | Decimal |  | İlk peşin iskontosu olanağı | 39 |
| `Pmt. Disc. Rcd.(LCY)` | Decimal |  | Alınan peşin iskontosu, yerel para biriminde | 40 |
| `Orig. Pmt. Disc. Possible(LCY)` | Decimal |  | İlk kullanılabilir peşin iskontosu, yerel para biriminde | 42 |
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
| `Debit Amount` | Decimal |  | Borç tutarı; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 58 |
| `Credit Amount` | Decimal |  | Alacak tutarı; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 59 |
| `Debit Amount (LCY)` | Decimal |  | Borç tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 60 |
| `Credit Amount (LCY)` | Decimal |  | Alacak tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 61 |
| `Document Date` | Date |  | Belge tarihi | 62 |
| `External Document No.` | Code | 35 | Dış belge numarası | 63 |
| `No. Series` | Code | 20 | Numara serisi | 64 |
| `Closed by Currency Code` | Code | 10 | Kapatan kaydın para birimi | 65 |
| `Closed by Currency Amount` | Decimal |  | Kapatan kaydın para biriminde tutar | 66 |
| `Adjusted Currency Factor` | Decimal |  | Değerlenmiş kur çarpanı | 73 |
| `Original Currency Factor` | Decimal |  | İlk kur çarpanı | 74 |
| `Original Amount` | Decimal |  | İlk tutar; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 75 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 76 |
| `Remaining Pmt. Disc. Possible` | Decimal |  | Kalan peşin iskontosu olanağı | 77 |
| `Pmt. Disc. Tolerance Date` | Date |  | Peşin iskontosu tolerans tarihi | 78 |
| `Max. Payment Tolerance` | Decimal |  | En çok ödeme toleransı | 79 |
| `Accepted Payment Tolerance` | Decimal |  | Kabul edilen ödeme toleransı | 81 |
| `Accepted Pmt. Disc. Tolerance` | Boolean |  | Peşin iskontosu toleransı kabul edildi | 82 |
| `Pmt. Tolerance (LCY)` | Decimal |  | Ödeme toleransı, yerel para biriminde | 83 |
| `Amount to Apply` | Decimal |  | Kapatılacak tutar | 84 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 85 |
| `Applying Entry` | Boolean |  | Kapatmayı yapan kayıt | 86 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 87 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 88 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 89 |
| `Prepayment` | Boolean |  | Ön ödeme (avans) | 90 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 95 |
| `Creditor No.` | Code | 20 | Alacaklı numarası | 170 |
| `Payment Reference` | Code | 50 | Ödeme referansı | 171 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 172 |
| `Applies-to Ext. Doc. No.` | Code | 35 | Kapatılacak dış belge numarası | 173 |
| `Invoice Received Date` | Date |  | Faturanın alındığı tarih | 175 |
| `Recipient Bank Account` | Code | 20 | Alıcının banka hesabı | 288 |
| `Message to Recipient` | Text | 140 | Alıcıya mesaj | 289 |
| `Exported to Payment File` | Boolean |  | Ödeme dosyasına aktarıldı | 290 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Remit-to Code` | Code | 20 | Ödeme adresi: kod | 1000 |
| `Dispute Status` | Code | 10 | Uyuşmazlık durumu | 1340 |
| `Recurring Billing` | Boolean |  | Abonelik faturalamasından oluştu; Subscription Billing eklentisi | 8000 |
| `SCF Payment Date` | Date |  | Tedarik zinciri finansmanı ödeme tarihi; Payment Practices eklentisi | 680 |
| `Rem. Amt for Withholding Tax` | Decimal |  | Stopaj için kalan tutar; Withholding Tax eklentisi | 6784 |
| `WHT Rem. Amt` | Decimal |  | Stopaj için kalan tutar; Withholding Tax eklentisi | 6785 |
| `Withholding Tax Amount` | Decimal |  | Stopaj tutarı; FlowField, SQL'de yok, kaynağı Withholding Tax Entry; Withholding Tax eklentisi | 6786 |
| `Withholding Tax Amount (LCY)` | Decimal |  | Stopaj tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Withholding Tax Entry; Withholding Tax eklentisi | 6787 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](#vendor) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Buy-from Vendor No.` | [`Vendor`](#vendor) | No. ile eşleşir |
| `Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Closed by Entry No.` | [`Vendor Ledger Entry`](#vendor-ledger-entry) | Entry No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Closed by Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Reversed by Entry No.` | [`Vendor Ledger Entry`](#vendor-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Vendor Ledger Entry`](#vendor-ledger-entry) | Entry No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Recipient Bank Account` | [`Vendor Bank Account`](#vendor-bank-account) | Code ile eşleşir; Vendor No. = Vendor No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Remit-to Code` | [`Remit Address`](#remit-address) | Code ile eşleşir; Vendor No. = Vendor No. |

## Detailed Vendor Ledg. Entry

Satıcı hareketlerinin ayrıntısı: ilk tutar, kapama, kur farkı, iskonto

> Tablo numarası 380. SQL adı: Business Central'da `[ŞİRKET ADI$Detailed Vendor Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Detailed Vendor Ledg_ Entry]`.

> `Ledger Entry Amount` = 1 satırlar ana hareketin tutarını, bütün satırların toplamı kalan tutarı verir.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Vendor Ledger Entry No.` | Integer |  | Satıcı hareketi numarası | 2 |
| `Entry Type` | Enum |  | Ayrıntı türü (kod listesi: Entry Type) | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Amount` | Decimal |  | Tutar | 7 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 8 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 9 |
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
| `Initial Entry Due Date` | Date |  | İlk kaydın vade tarihi | 20 |
| `Initial Entry Global Dim. 1` | Code | 20 | İlk kaydın 1. genel boyutu | 21 |
| `Initial Entry Global Dim. 2` | Code | 20 | İlk kaydın 2. genel boyutu | 22 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 24 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 25 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 29 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 30 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 31 |
| `Initial Document Type` | Enum |  | İlk kaydın belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 35 |
| `Applied Vend. Ledger Entry No.` | Integer |  | Kapatılan satıcı hareketi numarası | 36 |
| `Unapplied` | Boolean |  | Kapaması geri alındı | 37 |
| `Unapplied by Entry No.` | Integer |  | Kapamayı geri alan kaydın numarası | 38 |
| `Remaining Pmt. Disc. Possible` | Decimal |  | Kalan peşin iskontosu olanağı | 39 |
| `Max. Payment Tolerance` | Decimal |  | En çok ödeme toleransı | 40 |
| `Tax Jurisdiction Code` | Code | 10 | Vergi idaresi kodu | 41 |
| `Application No.` | Integer |  | Kapama numarası | 42 |
| `Ledger Entry Amount` | Boolean |  | Ana hareketin tutarına dahil mi | 43 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 44 |
| `Exch. Rate Adjmt. Reg. No.` | Integer |  | Kur değerleme defteri numarası | 45 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 95 |
| `Excluded from calculation` | Boolean |  | Hesaplama dışı | 7000004 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor Ledger Entry No.` | [`Vendor Ledger Entry`](#vendor-ledger-entry) | Entry No. ile eşleşir |
| `Vendor No.` | [`Vendor`](#vendor) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Initial Entry Global Dim. 1` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Initial Entry Global Dim. 2` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Unapplied by Entry No.` | [`Detailed Vendor Ledg. Entry`](#detailed-vendor-ledg-entry) | Entry No. ile eşleşir |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](17-kdv-vergi.md#tax-jurisdiction) | Code ile eşleşir |
| `Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Code ile eşleşir |
| `Exch. Rate Adjmt. Reg. No.` | [`Exch. Rate Adjmt. Reg.`](01-finans.md#exch-rate-adjmt-reg) | No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |

## Vendor Posting Group

Satıcı muhasebe grupları ve borç hesapları

> Tablo numarası 93. SQL adı: Business Central'da `[ŞİRKET ADI$Vendor Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Vendor Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Payables Account` | Code | 20 | Borçlar hesabı | 2 |
| `Service Charge Acc.` | Code | 20 | Hizmet bedeli hesabı | 7 |
| `Payment Disc. Debit Acc.` | Code | 20 | Peşin iskontosu borç hesabı | 8 |
| `Invoice Rounding Account` | Code | 20 | Fatura yuvarlama hesabı | 9 |
| `Debit Curr. Appln. Rndg. Acc.` | Code | 20 | Kur kapama yuvarlaması borç hesabı | 10 |
| `Credit Curr. Appln. Rndg. Acc.` | Code | 20 | Kur kapama yuvarlaması alacak hesabı | 11 |
| `Debit Rounding Account` | Code | 20 | Yuvarlama borç hesabı | 12 |
| `Credit Rounding Account` | Code | 20 | Yuvarlama alacak hesabı | 13 |
| `Payment Disc. Credit Acc.` | Code | 20 | Peşin iskontosu alacak hesabı | 16 |
| `Payment Tolerance Debit Acc.` | Code | 20 | Ödeme toleransı borç hesabı | 17 |
| `Payment Tolerance Credit Acc.` | Code | 20 | Ödeme toleransı alacak hesabı | 18 |
| `Description` | Text | 100 | Açıklama | 20 |
| `View All Accounts on Lookup` | Boolean |  | Aramada bütün hesapları göster | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Payables Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Service Charge Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payment Disc. Debit Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Invoice Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Debit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Credit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Debit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Credit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payment Disc. Credit Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payment Tolerance Debit Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payment Tolerance Credit Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Alt. Vendor Posting Group

Satıcı grubunun yerine kullanılabilecek gruplar

> Tablo numarası 961. SQL adı: Business Central'da `[ŞİRKET ADI$Alt_ Vendor Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Alt_ Vendor Posting Group]`.

**Birincil anahtar:** `Vendor Posting Group`, `Alt. Vendor Posting Group`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 1 |
| `Alt. Vendor Posting Group` | Code | 20 | Alternatif satıcı muhasebe grubu | 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Code ile eşleşir |
| `Alt. Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Code ile eşleşir |

## Vendor Bank Account

Satıcıların banka hesapları

> Tablo numarası 288. SQL adı: Business Central'da `[ŞİRKET ADI$Vendor Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Vendor Bank Account]`.

**Birincil anahtar:** `Vendor No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Vendor No.` | Code | 20 | Satıcı numarası | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 50 | Adın devamı | 5 |
| `Address` | Text | 100 | Adres | 6 |
| `Address 2` | Text | 50 | Adresin devamı | 7 |
| `City` | Text | 30 | İl/ilçe | 8 |
| `Post Code` | Code | 20 | Posta kodu | 9 |
| `Contact` | Text | 100 | İlgili kişi | 10 |
| `Phone No.` | Text | 30 | Telefon | 11 |
| `Telex No.` | Text | 20 | Teleks | 12 |
| `Bank Branch No.` | Text | 20 | Banka şube kodu | 13 |
| `Bank Account No.` | Text | 30 | Banka hesap numarası | 14 |
| `Transit No.` | Text | 20 | Transit numarası | 15 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 16 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 17 |
| `County` | Text | 30 | Bölge/eyalet | 18 |
| `Fax No.` | Text | 30 | Faks | 19 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 20 |
| `Language Code` | Code | 10 | Dil kodu | 21 |
| `E-Mail` | Text | 80 | E-posta | 22 |
| `Home Page` | Text | 255 | Web sitesi | 23 |
| `IBAN` | Code | 50 | IBAN | 24 |
| `SWIFT Code` | Code | 20 | SWIFT kodu | 25 |
| `Bank Clearing Code` | Text | 50 | Banka takas kodu | 1211 |
| `Bank Clearing Standard` | Text | 50 | Banka takas standardı | 1212 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](#vendor) | No. ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `SWIFT Code` | [`SWIFT Code`](04-banka-odeme.md#swift-code) | Code ile eşleşir |
| `Bank Clearing Standard` | [`Bank Clearing Standard`](04-banka-odeme.md#bank-clearing-standard) | Code ile eşleşir |

## Order Address

Satıcıların sipariş adresleri

> Tablo numarası 224. SQL adı: Business Central'da `[ŞİRKET ADI$Order Address$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Order Address]`.

**Birincil anahtar:** `Vendor No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Vendor No.` | Code | 20 | Satıcı numarası | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Contact` | Text | 100 | İlgili kişi | 8 |
| `Phone No.` | Text | 30 | Telefon | 9 |
| `Telex No.` | Text | 30 | Teleks | 10 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 54 |
| `Fax No.` | Text | 30 | Faks | 84 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 85 |
| `Post Code` | Code | 20 | Posta kodu | 91 |
| `County` | Text | 30 | Bölge/eyalet | 92 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](#vendor) | No. ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |

## Remit Address

Satıcıların ödeme gönderilecek adresleri

> Tablo numarası 2224. SQL adı: Business Central'da `[ŞİRKET ADI$Remit Address$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Remit Address]`.

**Birincil anahtar:** `Code`, `Vendor No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Vendor No.` | Code | 20 | Satıcı numarası | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Contact` | Text | 100 | İlgili kişi | 8 |
| `Phone No.` | Text | 30 | Telefon | 9 |
| `Default` | Boolean |  | Varsayılan | 10 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |
| `Fax No.` | Text | 30 | Faks | 84 |
| `Post Code` | Code | 20 | Posta kodu | 91 |
| `County` | Text | 30 | Bölge/eyalet | 92 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Vendor No.` | [`Vendor`](#vendor) | No. ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |

## Vendor Invoice Disc.

Satıcı fatura iskontosu koşulları

> Tablo numarası 24. SQL adı: Business Central'da `[ŞİRKET ADI$Vendor Invoice Disc_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Vendor Invoice Disc_]`.

**Birincil anahtar:** `Code`, `Currency Code`, `Minimum Amount`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Minimum Amount` | Decimal |  | En az tutar | 2 |
| `Discount %` | Decimal |  | İskonto (%) | 3 |
| `Service Charge` | Decimal |  | Hizmet bedeli | 4 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Vendor Templ.

Yeni satıcı açarken kullanılan şablonlar

> Tablo numarası 1383. SQL adı: Business Central'da `[ŞİRKET ADI$Vendor Templ_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Vendor Templ_]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Phone No.` | Text | 30 | Telefon | 9 |
| `Telex No.` | Text | 20 | Teleks | 10 |
| `Our Account No.` | Text | 20 | Karşı taraftaki hesap numaramız | 14 |
| `Territory Code` | Code | 10 | Satış bölgesi kodu | 15 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 16 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 17 |
| `Budgeted Amount` | Decimal |  | Bütçelenen tutar | 19 |
| `Vendor Posting Group` | Code | 20 | Satıcı muhasebe grubu | 21 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 22 |
| `Language Code` | Code | 10 | Dil kodu | 24 |
| `Statistics Group` | Integer |  | İstatistik grubu | 26 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 27 |
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 28 |
| `Purchaser Code` | Code | 20 | Satınalma temsilcisi kodu | 29 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 30 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 31 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 33 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |
| `Blocked` | Enum |  | Bloke (0 boş, 1 Ödeme, 2 Hepsi) | 39 |
| `Pay-to Vendor No.` | Code | 20 | Ödeme yapılacak satıcı numarası | 45 |
| `Priority` | Integer |  | Öncelik | 46 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 47 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 48 |
| `Application Method` | Enum |  | Kapama yöntemi (0 Elle, 1 En eskiyi kapat) | 80 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 82 |
| `Fax No.` | Text | 30 | Faks | 84 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 85 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 86 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 88 |
| `GLN` | Code | 13 | Küresel konum numarası (GLN) | 90 |
| `Post Code` | Code | 20 | Posta kodu | 91 |
| `County` | Text | 30 | Bölge/eyalet | 92 |
| `EORI Number` | Text | 40 | EORI (gümrük) numarası | 93 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 108 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 109 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 110 |
| `Block Payment Tolerance` | Boolean |  | Ödeme toleransı uygulanmasın | 116 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 124 |
| `Privacy Blocked` | Boolean |  | Gizlilik nedeniyle bloke | 150 |
| `Disable Search by Name` | Boolean |  | Ada göre aramayı kapat | 160 |
| `Creditor No.` | Code | 20 | Alacaklı numarası | 170 |
| `Cash Flow Payment Terms Code` | Code | 10 | Nakit akışı için ödeme koşulu kodu | 840 |
| `Partner Type` | Enum |  | Taraf türü (0 boş, 1 Şirket, 2 Kişi) | 132 |
| `Intrastat Partner Type` | Enum |  | Intrastat taraf türü (0 boş, 1 Şirket, 2 Kişi) | 133 |
| `Contact Type` | Enum |  | İlgili kişi türü (0 Şirket, 1 Kişi) | 5050 |
| `Mobile Phone No.` | Text | 30 | Cep telefonu | 5061 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 5701 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 7600 |
| `Document Sending Profile` | Code | 20 | Belge gönderme profili | 7601 |
| `Validate EU Vat Reg. No.` | Boolean |  | AB vergi numarasını doğrula | 7602 |
| `Copy Buy-from Add. to Qte From` | Enum |  | Tekliflerde satıcı adresi nereden kopyalansın (0 Şirket, 1 Kişi) | 7603 |
| `Over-Receipt Code` | Code | 20 | Fazla teslim alma kodu | 8510 |
| `Receive E-Document To` | Enum |  | Gelen e-belge neye dönüşsün; E-Document Core eklentisi | 6101 |
| `Default Trans. Type` | Code | 10 | Varsayılan işlem türü (Intrastat); Intrastat Core eklentisi | 4810 |
| `Default Trans. Type - Return` | Code | 10 | İadede varsayılan işlem türü (Intrastat); Intrastat Core eklentisi | 4811 |
| `Def. Transport Method` | Code | 10 | Varsayılan taşıma yöntemi; Intrastat Core eklentisi | 4812 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Territory Code` | [`Territory`](20-genel.md#territory) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Vendor Posting Group` | [`Vendor Posting Group`](#vendor-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](02-musteri.md#finance-charge-terms) | Code ile eşleşir |
| `Purchaser Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Invoice Disc. Code` | [`Vendor`](#vendor) | No. ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Pay-to Vendor No.` | [`Vendor`](#vendor) | No. ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Cash Flow Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Code ile eşleşir |
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Code ile eşleşir |
| `Over-Receipt Code` | [`Over-Receipt Code`](06-satinalma.md#over-receipt-code) | Code ile eşleşir |
| `Default Trans. Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Default Trans. Type - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Def. Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |
