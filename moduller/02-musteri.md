# Müşteri ve Alacaklar Modülü

[← Ana sayfa](../README.md) · 44 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`Customer`](#customer) | Müşteri kartı | 176 |
| [`Cust. Ledger Entry`](#cust-ledger-entry) | Müşteri hareketleri (cari hareket) | 96 |
| [`Detailed Cust. Ledg. Entry`](#detailed-cust-ledg-entry) | Müşteri hareketlerinin ayrıntısı: ilk tutar, kapama, kur farkı, iskonto | 40 |
| [`Customer Posting Group`](#customer-posting-group) | Müşteri muhasebe grupları ve alacak hesapları | 17 |
| [`Alt. Customer Posting Group`](#alt-customer-posting-group) | Müşteri grubunun yerine kullanılabilecek gruplar | 2 |
| [`Customer Bank Account`](#customer-bank-account) | Müşterilerin banka hesapları | 26 |
| [`Ship-to Address`](#ship-to-address) | Müşterilerin sevk adresleri | 28 |
| [`Customer Templ.`](#customer-templ) | Yeni müşteri açarken kullanılan şablonlar | 82 |
| [`Cust. Invoice Disc.`](#cust-invoice-disc) | Müşteri fatura iskontosu koşulları | 5 |
| [`Payment Terms`](#payment-terms) | Ödeme koşulları (vade ve peşin iskontosu) | 7 |
| [`Payment Term Translation`](#payment-term-translation) | Ödeme koşulu açıklamalarının çevirileri | 3 |
| [`Reminder Terms`](#reminder-terms) | İhtar (ödeme hatırlatma) koşulları | 10 |
| [`Reminder Level`](#reminder-level) | İhtar düzeyleri | 11 |
| [`Reminder Text`](#reminder-text) | İhtar mektubu metinleri | 6 |
| [`Reminder Header`](#reminder-header) | Taslak ihtar başlıkları | 50 |
| [`Reminder Line`](#reminder-line) | Taslak ihtar satırları | 30 |
| [`Issued Reminder Header`](#issued-reminder-header) | Kesinleşen ihtar başlıkları | 60 |
| [`Issued Reminder Line`](#issued-reminder-line) | Kesinleşen ihtar satırları | 31 |
| [`Reminder/Fin. Charge Entry`](#reminderfin-charge-entry) | Müşteri hareketlerine uygulanan ihtar ve gecikme faizi geçmişi | 16 |
| [`Finance Charge Terms`](#finance-charge-terms) | Gecikme faizi koşulları | 15 |
| [`Finance Charge Interest Rate`](#finance-charge-interest-rate) | Tarihe göre gecikme faizi oranları | 4 |
| [`Finance Charge Memo Header`](#finance-charge-memo-header) | Taslak gecikme faizi belgesi başlıkları | 43 |
| [`Finance Charge Memo Line`](#finance-charge-memo-line) | Taslak gecikme faizi belgesi satırları | 27 |
| [`Issued Fin. Charge Memo Header`](#issued-fin-charge-memo-header) | Kesinleşen gecikme faizi belgesi başlıkları | 49 |
| [`Issued Fin. Charge Memo Line`](#issued-fin-charge-memo-line) | Kesinleşen gecikme faizi belgesi satırları | 27 |
| [`Additional Fee Setup`](#additional-fee-setup) | İhtar düzeyine göre kademeli ek ücretler | 9 |
| [`Currency for Reminder Level`](#currency-for-reminder-level) | İhtar düzeyinin para birimine göre ek ücretleri | 5 |
| [`Currency for Fin. Charge Terms`](#currency-for-fin-charge-terms) | Gecikme faizi koşulunun para birimine göre ek ücretleri | 3 |
| [`Reminder Terms Translation`](#reminder-terms-translation) | İhtar koşulu metinlerinin çevirileri | 3 |
| [`Finance Charge Text`](#finance-charge-text) | Gecikme faizi belgesinin baş ve son metinleri | 4 |
| [`Reminder Comment Line`](#reminder-comment-line) | İhtarların yorumları | 6 |
| [`Fin. Charge Comment Line`](#fin-charge-comment-line) | Gecikme faizi belgelerinin yorumları | 6 |
| [`Reminder Attachment Text`](#reminder-attachment-text) | İhtar mektubu metinleri (dile göre) | 9 |
| [`Reminder Attachment Text Line`](#reminder-attachment-text-line) | İhtar mektubunun satırları | 5 |
| [`Reminder Email Text`](#reminder-email-text) | İhtar e-postası metinleri (dile göre) | 7 |
| [`Reminder Action Group`](#reminder-action-group) | İhtar otomasyonları | 7 |
| [`Reminder Action`](#reminder-action) | İhtar otomasyonunun adımları (oluştur, kesinleştir, gönder) | 5 |
| [`Create Reminders Setup`](#create-reminders-setup) | İhtar oluşturma adımının ayarları | 9 |
| [`Issue Reminders Setup`](#issue-reminders-setup) | İhtar kesinleştirme adımının ayarları | 10 |
| [`Send Reminders Setup`](#send-reminders-setup) | İhtar gönderme adımının ayarları | 13 |
| [`Reminder Action Group Log`](#reminder-action-group-log) | İhtar otomasyonu çalıştırma günlüğü | 7 |
| [`Reminder Action Log`](#reminder-action-log) | İhtar otomasyonu adımlarının günlüğü | 11 |
| [`Reminder Automation Error`](#reminder-automation-error) | İhtar otomasyonunun hataları | 9 |
| [`Line Fee Note on Report Hist.`](#line-fee-note-on-report-hist) | Fatura üzerine basılan ek ücret notlarının geçmişi | 6 |

## Customer

Müşteri kartı

> Tablo numarası 18. SQL adı: Business Central'da `[ŞİRKET ADI$Customer$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Customer]`.

> Bakiye (`Balance (LCY)`) FlowField'dır, SQL'de sütunu yoktur. `Detailed Cust. Ledg. Entry` tablosundaki `Amount (LCY)` toplanarak bulunur.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Müşteri numarası | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Search Name` | Code | 100 | Arama adı | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Contact` | Text | 100 | İlgili kişi | 8 |
| `Phone No.` | Text | 30 | Telefon | 9 |
| `Telex No.` | Text | 20 | Teleks | 10 |
| `Document Sending Profile` | Code | 20 | Belge gönderme profili | 11 |
| `Ship-to Code` | Code | 10 | Sevk adresi kodu | 12 |
| `Our Account No.` | Text | 20 | Karşı taraftaki hesap numaramız | 14 |
| `Territory Code` | Code | 10 | Satış bölgesi kodu | 15 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 16 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 17 |
| `Chain Name` | Code | 10 | Zincir adı | 18 |
| `Budgeted Amount` | Decimal |  | Bütçelenen tutar | 19 |
| `Credit Limit (LCY)` | Decimal |  | Kredi limiti, yerel para biriminde | 20 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 21 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 22 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 23 |
| `Language Code` | Code | 10 | Dil kodu | 24 |
| `Registration Number` | Text | 50 | Sicil numarası | 25 |
| `Statistics Group` | Integer |  | İstatistik grubu | 26 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 27 |
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 28 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 29 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 30 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 31 |
| `Place of Export` | Code | 20 | İhracat yeri | 32 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 33 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 34 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |
| `Collection Method` | Code | 20 | Tahsilat yöntemi | 36 |
| `Amount` | Decimal |  | Tutar | 37 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 38 |
| `Blocked` | Enum |  | Bloke (0 boş, 1 Sevkiyat, 2 Fatura, 3 Hepsi) | 39 |
| `Invoice Copies` | Integer |  | Fatura kopya sayısı; kaldırılacak | 40 |
| `Last Statement No.` | Integer |  | Son ekstre numarası | 41 |
| `Print Statements` | Boolean |  | Ekstre yazdırılsın mı | 42 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 45 |
| `Priority` | Integer |  | Öncelik | 46 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 47 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 48 |
| `First Transaction Date` | Date |  | İlk işlem tarihi; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 52 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 53 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 54 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 55 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 56 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 57 |
| `Balance` | Decimal |  | Bakiye; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 58 |
| `Balance (LCY)` | Decimal |  | Bakiye, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 59 |
| `Net Change` | Decimal |  | Dönem net değişimi; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 60 |
| `Net Change (LCY)` | Decimal |  | Dönem net değişimi, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 61 |
| `Sales (LCY)` | Decimal |  | Satış tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 62 |
| `Profit (LCY)` | Decimal |  | Kâr, yerel para biriminde; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 63 |
| `Inv. Discounts (LCY)` | Decimal |  | Fatura iskontoları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 64 |
| `Pmt. Discounts (LCY)` | Decimal |  | Peşin iskontoları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 65 |
| `Balance Due` | Decimal |  | Vadesi gelen bakiye; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 66 |
| `Balance Due (LCY)` | Decimal |  | Vadesi gelen bakiye, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 67 |
| `Payments` | Decimal |  | Ödemeler; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 69 |
| `Invoice Amounts` | Decimal |  | Fatura tutarları; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 70 |
| `Cr. Memo Amounts` | Decimal |  | Alacak dekontu tutarları; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 71 |
| `Finance Charge Memo Amounts` | Decimal |  | Gecikme faizi belgeleri tutarı; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 72 |
| `Payments (LCY)` | Decimal |  | Ödemeler, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 74 |
| `Inv. Amounts (LCY)` | Decimal |  | Fatura tutarları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 75 |
| `Cr. Memo Amounts (LCY)` | Decimal |  | Alacak dekontu tutarları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 76 |
| `Fin. Charge Memo Amounts (LCY)` | Decimal |  | Gecikme faizi belgeleri tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 77 |
| `Outstanding Orders` | Decimal |  | Açık sipariş tutarı; FlowField, SQL'de yok, kaynağı Sales Line | 78 |
| `Shipped Not Invoiced` | Decimal |  | Sevk edilip faturalanmayan tutar; FlowField, SQL'de yok, kaynağı Sales Line | 79 |
| `Application Method` | Enum |  | Kapama yöntemi (0 Elle, 1 En eskiyi kapat) | 80 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 82 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 83 |
| `Fax No.` | Text | 30 | Faks | 84 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 85 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 86 |
| `Combine Shipments` | Boolean |  | Sevkiyatlar tek faturada birleştirilsin | 87 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 88 |
| `GLN` | Code | 13 | Küresel konum numarası (GLN) | 90 |
| `Post Code` | Code | 20 | Posta kodu | 91 |
| `County` | Text | 30 | Bölge/eyalet | 92 |
| `EORI Number` | Text | 40 | EORI (gümrük) numarası | 93 |
| `Use GLN in Electronic Document` | Boolean |  | Elektronik belgede GLN kullan | 95 |
| `Debit Amount` | Decimal |  | Borç tutarı; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 97 |
| `Credit Amount` | Decimal |  | Alacak tutarı; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 98 |
| `Debit Amount (LCY)` | Decimal |  | Borç tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 99 |
| `Credit Amount (LCY)` | Decimal |  | Alacak tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 100 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 104 |
| `Reminder Amounts` | Decimal |  | İhtar tutarları; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 105 |
| `Reminder Amounts (LCY)` | Decimal |  | İhtar tutarları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 106 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 108 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 109 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 110 |
| `Currency Filter` | Code | 10 | Para birimi süzgeci; FlowFilter, SQL'de yok | 111 |
| `Outstanding Orders (LCY)` | Decimal |  | Açık sipariş tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Sales Line | 113 |
| `Shipped Not Invoiced (LCY)` | Decimal |  | Sevk edilip faturalanmayan tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Sales Line | 114 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 115 |
| `Block Payment Tolerance` | Boolean |  | Ödeme toleransı uygulanmasın | 116 |
| `Pmt. Disc. Tolerance (LCY)` | Decimal |  | Peşin iskontosu toleransı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 117 |
| `Pmt. Tolerance (LCY)` | Decimal |  | Ödeme toleransı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 118 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 119 |
| `Refunds` | Decimal |  | Geri ödemeler; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 120 |
| `Refunds (LCY)` | Decimal |  | Geri ödemeler, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 121 |
| `Other Amounts` | Decimal |  | Diğer tutarlar; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 122 |
| `Other Amounts (LCY)` | Decimal |  | Diğer tutarlar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 123 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 124 |
| `Outstanding Invoices (LCY)` | Decimal |  | Kaydedilmemiş fatura tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Sales Line | 125 |
| `Outstanding Invoices` | Decimal |  | Kaydedilmemiş fatura tutarı; FlowField, SQL'de yok, kaynağı Sales Line | 126 |
| `Bill-to No. Of Archived Doc.` | Integer |  | Fatura müşterisi: arşivlenen belge sayısı; FlowField, SQL'de yok, kaynağı Sales Header Archive | 130 |
| `Sell-to No. Of Archived Doc.` | Integer |  | Sipariş müşterisi: arşivlenen belge sayısı; FlowField, SQL'de yok, kaynağı Sales Header Archive | 131 |
| `Partner Type` | Enum |  | Taraf türü (0 boş, 1 Şirket, 2 Kişi) | 132 |
| `Intrastat Partner Type` | Enum |  | Intrastat taraf türü (0 boş, 1 Şirket, 2 Kişi) | 133 |
| `Exclude from Pmt. Practices` | Boolean |  | Ödeme uygulamaları raporu dışı | 134 |
| `Image` | Media |  | Resim (medya) | 140 |
| `Privacy Blocked` | Boolean |  | Gizlilik nedeniyle bloke | 150 |
| `Disable Search by Name` | Boolean |  | Ada göre aramayı kapat | 160 |
| `Allow Multiple Posting Groups` | Boolean |  | Birden çok muhasebe grubuna izin ver | 175 |
| `Preferred Bank Account Code` | Code | 20 | Tercih edilen banka hesabı kodu | 288 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |
| `Cash Flow Payment Terms Code` | Code | 10 | Nakit akışı için ödeme koşulu kodu | 840 |
| `Primary Contact No.` | Code | 20 | Ana ilgili kişi numarası | 5049 |
| `Contact Type` | Enum |  | İlgili kişi türü (0 Şirket, 1 Kişi) | 5050 |
| `Mobile Phone No.` | Text | 30 | Cep telefonu | 5061 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 5750 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5790 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5792 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `No. of Quotes` | Integer |  | Teklif sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7171 |
| `No. of Blanket Orders` | Integer |  | Çerçeve sipariş sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7172 |
| `No. of Orders` | Integer |  | Sipariş sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7173 |
| `No. of Invoices` | Integer |  | Fatura sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7174 |
| `No. of Return Orders` | Integer |  | İade siparişi sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7175 |
| `No. of Credit Memos` | Integer |  | Alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7176 |
| `No. of Pstd. Shipments` | Integer |  | Kaydedilmiş sevkiyat sayısı; FlowField, SQL'de yok, kaynağı Sales Shipment Header | 7177 |
| `No. of Pstd. Invoices` | Integer |  | Kaydedilmiş fatura sayısı; FlowField, SQL'de yok, kaynağı Sales Invoice Header | 7178 |
| `No. of Pstd. Return Receipts` | Integer |  | Kaydedilmiş iade girişi sayısı; FlowField, SQL'de yok, kaynağı Return Receipt Header | 7179 |
| `No. of Pstd. Credit Memos` | Integer |  | Kaydedilmiş alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Sales Cr.Memo Header | 7180 |
| `No. of Ship-to Addresses` | Integer |  | Sevk adresi sayısı; FlowField, SQL'de yok, kaynağı Ship-to Address | 7181 |
| `Bill-To No. of Quotes` | Integer |  | Fatura müşterisi olduğu teklif sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7182 |
| `Bill-To No. of Blanket Orders` | Integer |  | Fatura müşterisi olduğu çerçeve sipariş sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7183 |
| `Bill-To No. of Orders` | Integer |  | Fatura müşterisi olduğu sipariş sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7184 |
| `Bill-To No. of Invoices` | Integer |  | Fatura müşterisi olduğu fatura sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7185 |
| `Bill-To No. of Return Orders` | Integer |  | Fatura müşterisi olduğu iade siparişi sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7186 |
| `Bill-To No. of Credit Memos` | Integer |  | Fatura müşterisi olduğu alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Sales Header | 7187 |
| `Bill-To No. of Pstd. Shipments` | Integer |  | Fatura müşterisi olduğu kaydedilmiş sevkiyat sayısı; FlowField, SQL'de yok, kaynağı Sales Shipment Header | 7188 |
| `Bill-To No. of Pstd. Invoices` | Integer |  | Fatura müşterisi olduğu kaydedilmiş fatura sayısı; FlowField, SQL'de yok, kaynağı Sales Invoice Header | 7189 |
| `Bill-To No. of Pstd. Return R.` | Integer |  | Fatura müşterisi olduğu kaydedilmiş iade girişi sayısı; FlowField, SQL'de yok, kaynağı Return Receipt Header | 7190 |
| `Bill-To No. of Pstd. Cr. Memos` | Integer |  | Fatura müşterisi olduğu kaydedilmiş alacak dekontu sayısı; FlowField, SQL'de yok, kaynağı Sales Cr.Memo Header | 7191 |
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 7600 |
| `Copy Sell-to Addr. to Qte From` | Enum |  | Tekliflerde müşteri adresi nereden kopyalansın (0 Şirket, 1 Kişi) | 7601 |
| `Validate EU Vat Reg. No.` | Boolean |  | AB vergi numarasını doğrula | 7602 |
| `Currency Id` | Guid |  | Para birimi kaydının SystemId değeri | 8001 |
| `Payment Terms Id` | Guid |  | Ödeme koşulları kaydının SystemId değeri | 8002 |
| `Shipment Method Id` | Guid |  | Teslim şekli kaydının SystemId değeri | 8003 |
| `Payment Method Id` | Guid |  | Ödeme yöntemi kaydının SystemId değeri | 8004 |
| `Tax Area ID` | Guid |  | Vergi bölgesi kaydının SystemId değeri | 9003 |
| `Contact ID` | Guid |  | İlgili kişi kaydının SystemId değeri | 9005 |
| `Contact Graph Id` | Text | 250 | İlgili kişinin Microsoft Graph kimliği | 9006 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 5900 |
| `Contract Gain/Loss Amount` | Decimal |  | Sözleşme kâr/zarar tutarı; FlowField, SQL'de yok, kaynağı Contract Gain/Loss Entry | 5902 |
| `Ship-to Filter` | Code | 10 | Sevk adresi: süzgeç; FlowFilter, SQL'de yok | 5903 |
| `Outstanding Serv. Orders (LCY)` | Decimal |  | Açık servis siparişleri, yerel para biriminde; FlowField, SQL'de yok, kaynağı Service Line | 5910 |
| `Serv Shipped Not Invoiced(LCY)` | Decimal |  | Sevk edilip faturalanmayan servis, yerel para biriminde; FlowField, SQL'de yok, kaynağı Service Line | 5911 |
| `Outstanding Serv.Invoices(LCY)` | Decimal |  | Kaydedilmemiş servis faturaları, yerel para biriminde; FlowField, SQL'de yok, kaynağı Service Line | 5912 |
| `Combine Service Shipments` | Boolean |  | Servis sevkiyatları tek faturada birleştirilsin | 5930 |
| `Use Reg. No. in E-Document` | Boolean |  | E-belgede sicil numarasını kullan; E-Document Core eklentisi | 6101 |
| `Cust. Subscription Contracts` | Integer |  | Müşteri abonelik sözleşmesi sayısı; FlowField, SQL'de yok, kaynağı Customer Subscription Contract; Subscription Billing eklentisi | 8010 |
| `Default Trans. Type` | Code | 10 | Varsayılan işlem türü (Intrastat); Intrastat Core eklentisi | 4810 |
| `Default Trans. Type - Return` | Code | 10 | İadede varsayılan işlem türü (Intrastat); Intrastat Core eklentisi | 4811 |
| `Def. Transport Method` | Code | 10 | Varsayılan taşıma yöntemi; Intrastat Core eklentisi | 4812 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Code ile eşleşir |
| `Ship-to Code` | [`Ship-to Address`](#ship-to-address) | Code ile eşleşir; Customer No. = No. |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](#payment-terms) | Code ile eşleşir |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Invoice Disc. Code` | [`Customer`](#customer) | No. ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Preferred Bank Account Code` | [`Customer Bank Account`](#customer-bank-account) | Code ile eşleşir; Customer No. = No. |
| `Cash Flow Payment Terms Code` | [`Payment Terms`](#payment-terms) | Code ile eşleşir |
| `Primary Contact No.` | [`Contact`](16-crm.md#contact) | No. ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Code ile eşleşir |
| `Currency Id` | [`Currency`](01-finans.md#currency) | SystemId ile eşleşir |
| `Payment Terms Id` | [`Payment Terms`](#payment-terms) | SystemId ile eşleşir |
| `Shipment Method Id` | [`Shipment Method`](20-genel.md#shipment-method) | SystemId ile eşleşir |
| `Payment Method Id` | [`Payment Method`](04-banka-odeme.md#payment-method) | SystemId ile eşleşir |
| `Service Zone Code` | [`Service Zone`](15-servis.md#service-zone) | Code ile eşleşir |
| `Default Trans. Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Default Trans. Type - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Def. Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |

## Cust. Ledger Entry

Müşteri hareketleri (cari hareket)

> Tablo numarası 21. SQL adı: Business Central'da `[ŞİRKET ADI$Cust_ Ledger Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cust_ Ledger Entry]`.

> Tutar ve kalan tutar (`Amount (LCY)`, `Remaining Amt. (LCY)`) FlowField'dır. SQL'de `Detailed Cust. Ledg. Entry` tablosundan hesaplayın.

> Borç artı, alacak eksi tutardır: fatura artı, tahsilat ve alacak dekontu eksi.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Late Payment Prediction `$3d5b2137-efeb-4014-8489-41d37f8fd4c3`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Customer Name` | Text | 100 | Müşteri adı | 8 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 10 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Amount` | Decimal |  | Tutar; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 13 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 14 |
| `Original Amt. (LCY)` | Decimal |  | İlk tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 15 |
| `Remaining Amt. (LCY)` | Decimal |  | Kalan tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 16 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 17 |
| `Sales (LCY)` | Decimal |  | Satış tutarı, yerel para biriminde | 18 |
| `Profit (LCY)` | Decimal |  | Kâr, yerel para biriminde | 19 |
| `Inv. Discount (LCY)` | Decimal |  | Fatura iskontosu, yerel para biriminde | 20 |
| `Sell-to Customer No.` | Code | 20 | Siparişi veren müşteri numarası | 21 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 22 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 23 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 24 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 25 |
| `User ID` | Code | 50 | Kullanıcı | 27 |
| `Source Code` | Code | 10 | Kaynak kodu | 28 |
| `On Hold` | Code | 3 | Beklemede işareti | 33 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 34 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 35 |
| `Open` | Boolean |  | Açık mı | 36 |
| `Due Date` | Date |  | Vade tarihi | 37 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 38 |
| `Original Pmt. Disc. Possible` | Decimal |  | İlk peşin iskontosu olanağı | 39 |
| `Pmt. Disc. Given (LCY)` | Decimal |  | Verilen peşin iskontosu, yerel para biriminde | 40 |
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
| `Debit Amount` | Decimal |  | Borç tutarı; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 58 |
| `Credit Amount` | Decimal |  | Alacak tutarı; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 59 |
| `Debit Amount (LCY)` | Decimal |  | Borç tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 60 |
| `Credit Amount (LCY)` | Decimal |  | Alacak tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 61 |
| `Document Date` | Date |  | Belge tarihi | 62 |
| `External Document No.` | Code | 35 | Dış belge numarası | 63 |
| `Calculate Interest` | Boolean |  | Faiz hesaplansın | 64 |
| `Closing Interest Calculated` | Boolean |  | Kapanış faizi hesaplandı | 65 |
| `No. Series` | Code | 20 | Numara serisi | 66 |
| `Closed by Currency Code` | Code | 10 | Kapatan kaydın para birimi | 67 |
| `Closed by Currency Amount` | Decimal |  | Kapatan kaydın para biriminde tutar | 68 |
| `Adjusted Currency Factor` | Decimal |  | Değerlenmiş kur çarpanı | 73 |
| `Original Currency Factor` | Decimal |  | İlk kur çarpanı | 74 |
| `Original Amount` | Decimal |  | İlk tutar; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 75 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 76 |
| `Remaining Pmt. Disc. Possible` | Decimal |  | Kalan peşin iskontosu olanağı | 77 |
| `Pmt. Disc. Tolerance Date` | Date |  | Peşin iskontosu tolerans tarihi | 78 |
| `Max. Payment Tolerance` | Decimal |  | En çok ödeme toleransı | 79 |
| `Last Issued Reminder Level` | Integer |  | Son gönderilen ihtar düzeyi | 80 |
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
| `Payment Reference` | Code | 50 | Ödeme referansı | 171 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 172 |
| `Applies-to Ext. Doc. No.` | Code | 35 | Kapatılacak dış belge numarası | 173 |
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
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `Dispute Status` | Code | 10 | Uyuşmazlık durumu | 1340 |
| `Promised Pay Date` | Date |  | Söz verilen ödeme tarihi | 1341 |
| `Shpfy Transaction Id` | BigInteger |  | Shopify ödeme işlemi kimliği; Shopify Connector eklentisi | 30100 |
| `Recurring Billing` | Boolean |  | Abonelik faturalamasından oluştu; Subscription Billing eklentisi | 8000 |
| `Payment Prediction` | Option |  | Ödeme tahmini (zamanında mı, geç mi); Late Payment Prediction eklentisi | 1300 |
| `Prediction Confidence` | Option |  | Tahminin güven düzeyi (0 boş, 1 Düşük, 2 Orta, 3 Yüksek); Late Payment Prediction eklentisi | 1301 |
| `Prediction Confidence %` | Decimal |  | Tahminin güven yüzdesi; Late Payment Prediction eklentisi | 1302 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Sell-to Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Closed by Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Transaction No.` | [`G/L Transaction`](01-finans.md#gl-transaction) | No. ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Closed by Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Reversed by Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Recipient Bank Account` | [`Customer Bank Account`](#customer-bank-account) | Code ile eşleşir; Customer No. = Customer No. |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Customer No. |

## Detailed Cust. Ledg. Entry

Müşteri hareketlerinin ayrıntısı: ilk tutar, kapama, kur farkı, iskonto

> Tablo numarası 379. SQL adı: Business Central'da `[ŞİRKET ADI$Detailed Cust_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Detailed Cust_ Ledg_ Entry]`.

> `Ledger Entry Amount` = 1 satırlar ana hareketin tutarını, bütün satırların toplamı kalan tutarı verir.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Cust. Ledger Entry No.` | Integer |  | Müşteri hareketi numarası | 2 |
| `Entry Type` | Enum |  | Ayrıntı türü (kod listesi: Entry Type) | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Amount` | Decimal |  | Tutar | 7 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 8 |
| `Customer No.` | Code | 20 | Müşteri numarası | 9 |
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
| `Applied Cust. Ledger Entry No.` | Integer |  | Kapatılan müşteri hareketi numarası | 36 |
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
| `Cust. Ledger Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir |
| `Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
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
| `Unapplied by Entry No.` | [`Detailed Cust. Ledg. Entry`](#detailed-cust-ledg-entry) | Entry No. ile eşleşir |
| `Tax Jurisdiction Code` | [`Tax Jurisdiction`](17-kdv-vergi.md#tax-jurisdiction) | Code ile eşleşir |
| `Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |
| `Exch. Rate Adjmt. Reg. No.` | [`Exch. Rate Adjmt. Reg.`](01-finans.md#exch-rate-adjmt-reg) | No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](01-finans.md#gl-register) | No. ile eşleşir |

## Customer Posting Group

Müşteri muhasebe grupları ve alacak hesapları

> Tablo numarası 92. SQL adı: Business Central'da `[ŞİRKET ADI$Customer Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Customer Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Receivables Account` | Code | 20 | Alacaklar hesabı | 2 |
| `Service Charge Acc.` | Code | 20 | Hizmet bedeli hesabı | 7 |
| `Payment Disc. Debit Acc.` | Code | 20 | Peşin iskontosu borç hesabı | 8 |
| `Invoice Rounding Account` | Code | 20 | Fatura yuvarlama hesabı | 9 |
| `Additional Fee Account` | Code | 20 | Ek ücret hesabı | 10 |
| `Interest Account` | Code | 20 | Faiz hesabı | 11 |
| `Debit Curr. Appln. Rndg. Acc.` | Code | 20 | Kur kapama yuvarlaması borç hesabı | 12 |
| `Credit Curr. Appln. Rndg. Acc.` | Code | 20 | Kur kapama yuvarlaması alacak hesabı | 13 |
| `Debit Rounding Account` | Code | 20 | Yuvarlama borç hesabı | 14 |
| `Credit Rounding Account` | Code | 20 | Yuvarlama alacak hesabı | 15 |
| `Payment Disc. Credit Acc.` | Code | 20 | Peşin iskontosu alacak hesabı | 16 |
| `Payment Tolerance Debit Acc.` | Code | 20 | Ödeme toleransı borç hesabı | 17 |
| `Payment Tolerance Credit Acc.` | Code | 20 | Ödeme toleransı alacak hesabı | 18 |
| `Add. Fee per Line Account` | Code | 20 | Satır başına ek ücret hesabı | 19 |
| `Description` | Text | 100 | Açıklama | 20 |
| `View All Accounts on Lookup` | Boolean |  | Aramada bütün hesapları göster | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Receivables Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Service Charge Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payment Disc. Debit Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Invoice Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Additional Fee Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Interest Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Debit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Credit Curr. Appln. Rndg. Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Debit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Credit Rounding Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payment Disc. Credit Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payment Tolerance Debit Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Payment Tolerance Credit Acc.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |
| `Add. Fee per Line Account` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir |

## Alt. Customer Posting Group

Müşteri grubunun yerine kullanılabilecek gruplar

> Tablo numarası 960. SQL adı: Business Central'da `[ŞİRKET ADI$Alt_ Customer Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Alt_ Customer Posting Group]`.

**Birincil anahtar:** `Customer Posting Group`, `Alt. Customer Posting Group`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 1 |
| `Alt. Customer Posting Group` | Code | 20 | Alternatif müşteri muhasebe grubu | 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |
| `Alt. Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |

## Customer Bank Account

Müşterilerin banka hesapları

> Tablo numarası 287. SQL adı: Business Central'da `[ŞİRKET ADI$Customer Bank Account$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Customer Bank Account]`.

**Birincil anahtar:** `Customer No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer No.` | Code | 20 | Müşteri numarası | 1 |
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
| `Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `SWIFT Code` | [`SWIFT Code`](04-banka-odeme.md#swift-code) | Code ile eşleşir |
| `Bank Clearing Standard` | [`Bank Clearing Standard`](04-banka-odeme.md#bank-clearing-standard) | Code ile eşleşir |

## Ship-to Address

Müşterilerin sevk adresleri

> Tablo numarası 222. SQL adı: Business Central'da `[ŞİRKET ADI$Ship-to Address$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Ship-to Address]`.

**Birincil anahtar:** `Customer No.`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Customer No.` | Code | 20 | Müşteri numarası | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `City` | Text | 30 | İl/ilçe | 7 |
| `Contact` | Text | 100 | İlgili kişi | 8 |
| `Phone No.` | Text | 30 | Telefon | 9 |
| `Telex No.` | Text | 30 | Teleks | 10 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 29 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 30 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 31 |
| `Place of Export` | Code | 20 | İhracat yeri | 32 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 54 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 83 |
| `Fax No.` | Text | 30 | Faks | 84 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 85 |
| `GLN` | Code | 13 | Küresel konum numarası (GLN) | 90 |
| `Post Code` | Code | 20 | Posta kodu | 91 |
| `County` | Text | 30 | Bölge/eyalet | 92 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 108 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 109 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5792 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 5900 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Service Zone Code` | [`Service Zone`](15-servis.md#service-zone) | Code ile eşleşir |

## Customer Templ.

Yeni müşteri açarken kullanılan şablonlar

> Tablo numarası 1381. SQL adı: Business Central'da `[ŞİRKET ADI$Customer Templ_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Customer Templ_]`.

> Eski sürümlerde `Customer Template` tablosu kullanılırdı.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Intrastat Core `$70912191-3c4c-49fc-a1de-bc6ea1ac9da6`.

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
| `Document Sending Profile` | Code | 20 | Belge gönderme profili | 11 |
| `Our Account No.` | Text | 20 | Karşı taraftaki hesap numaramız | 14 |
| `Territory Code` | Code | 10 | Satış bölgesi kodu | 15 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 16 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 17 |
| `Chain Name` | Code | 10 | Zincir adı | 18 |
| `Budgeted Amount` | Decimal |  | Bütçelenen tutar | 19 |
| `Credit Limit (LCY)` | Decimal |  | Kredi limiti, yerel para biriminde | 20 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 21 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 22 |
| `Customer Price Group` | Code | 10 | Müşteri fiyat grubu | 23 |
| `Language Code` | Code | 10 | Dil kodu | 24 |
| `Statistics Group` | Integer |  | İstatistik grubu | 26 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 27 |
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 28 |
| `Salesperson Code` | Code | 20 | Satış temsilcisi kodu | 29 |
| `Shipment Method Code` | Code | 10 | Teslim şekli kodu | 30 |
| `Shipping Agent Code` | Code | 10 | Nakliyeci kodu | 31 |
| `Place of Export` | Code | 20 | İhracat yeri | 32 |
| `Invoice Disc. Code` | Code | 20 | Fatura iskontosu kodu | 33 |
| `Customer Disc. Group` | Code | 20 | Müşteri iskonto grubu | 34 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 35 |
| `Collection Method` | Code | 20 | Tahsilat yöntemi | 36 |
| `Amount` | Decimal |  | Tutar | 37 |
| `Blocked` | Enum |  | Bloke (0 boş, 1 Sevkiyat, 2 Fatura, 3 Hepsi) | 39 |
| `Print Statements` | Boolean |  | Ekstre yazdırılsın mı | 42 |
| `Bill-to Customer No.` | Code | 20 | Fatura kesilen müşteri numarası | 45 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 47 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 48 |
| `Application Method` | Enum |  | Kapama yöntemi (0 Elle, 1 En eskiyi kapat) | 80 |
| `Prices Including VAT` | Boolean |  | Fiyatlar KDV dahil | 82 |
| `Location Code` | Code | 10 | Lokasyon (depo) kodu | 83 |
| `Fax No.` | Text | 30 | Faks | 84 |
| `Telex Answer Back` | Text | 20 | Teleks yanıt kodu | 85 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 86 |
| `Combine Shipments` | Boolean |  | Sevkiyatlar tek faturada birleştirilsin | 87 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 88 |
| `GLN` | Code | 13 | Küresel konum numarası (GLN) | 90 |
| `Post Code` | Code | 20 | Posta kodu | 91 |
| `County` | Text | 30 | Bölge/eyalet | 92 |
| `EORI Number` | Text | 40 | EORI (gümrük) numarası | 93 |
| `Use GLN in Electronic Document` | Boolean |  | Elektronik belgede GLN kullan | 95 |
| `E-Mail` | Text | 80 | E-posta | 102 |
| `Home Page` | Text | 255 | Web sitesi | 103 |
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 104 |
| `No. Series` | Code | 20 | Numara serisi | 107 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 108 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 109 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 110 |
| `Reserve` | Enum |  | Rezervasyon ayarı (0 Hiçbir zaman, 1 İsteğe bağlı, 2 Her zaman) | 115 |
| `Block Payment Tolerance` | Boolean |  | Ödeme toleransı uygulanmasın | 116 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 119 |
| `Prepayment %` | Decimal |  | Ön ödeme (avans) oranı (%) | 124 |
| `Partner Type` | Enum |  | Taraf türü (0 boş, 1 Şirket, 2 Kişi) | 132 |
| `Intrastat Partner Type` | Enum |  | Intrastat taraf türü (0 boş, 1 Şirket, 2 Kişi) | 133 |
| `Privacy Blocked` | Boolean |  | Gizlilik nedeniyle bloke | 150 |
| `Disable Search by Name` | Boolean |  | Ada göre aramayı kapat | 160 |
| `Allow Multiple Posting Groups` | Boolean |  | Birden çok muhasebe grubuna izin ver | 175 |
| `Cash Flow Payment Terms Code` | Code | 10 | Nakit akışı için ödeme koşulu kodu | 840 |
| `Contact Type` | Enum |  | İlgili kişi türü (0 Şirket, 1 Kişi) | 5050 |
| `Mobile Phone No.` | Text | 30 | Cep telefonu | 5061 |
| `Responsibility Center` | Code | 10 | Sorumluluk merkezi | 5700 |
| `Shipping Advice` | Enum |  | Sevk şekli (0 Kısmi, 1 Tam) | 5750 |
| `Shipping Time` | DateFormula |  | Nakliye süresi | 5790 |
| `Shipping Agent Service Code` | Code | 10 | Nakliyeci hizmet kodu | 5792 |
| `Price Calculation Method` | Enum |  | Fiyat hesaplama yöntemi (0 boş, 1 En düşük fiyat) | 7000 |
| `Allow Line Disc.` | Boolean |  | Satır iskontosuna izin ver | 7001 |
| `Base Calendar Code` | Code | 10 | Temel takvim kodu | 7600 |
| `Copy Sell-to Addr. to Qte From` | Enum |  | Tekliflerde müşteri adresi nereden kopyalansın (0 Şirket, 1 Kişi) | 7601 |
| `Validate EU Vat Reg. No.` | Boolean |  | AB vergi numarasını doğrula | 7602 |
| `Service Zone Code` | Code | 10 | Servis bölgesi kodu | 5900 |
| `Combine Service Shipments` | Boolean |  | Servis sevkiyatları tek faturada birleştirilsin | 5930 |
| `Default Trans. Type` | Code | 10 | Varsayılan işlem türü (Intrastat); Intrastat Core eklentisi | 4810 |
| `Default Trans. Type - Return` | Code | 10 | İadede varsayılan işlem türü (Intrastat); Intrastat Core eklentisi | 4811 |
| `Def. Transport Method` | Code | 10 | Varsayılan taşıma yöntemi; Intrastat Core eklentisi | 4812 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Document Sending Profile` | [`Document Sending Profile`](20-genel.md#document-sending-profile) | Code ile eşleşir |
| `Territory Code` | [`Territory`](20-genel.md#territory) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Customer Price Group` | [`Customer Price Group`](07-fiyat.md#customer-price-group) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](#payment-terms) | Code ile eşleşir |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Code ile eşleşir |
| `Salesperson Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Shipment Method Code` | [`Shipment Method`](20-genel.md#shipment-method) | Code ile eşleşir |
| `Shipping Agent Code` | [`Shipping Agent`](20-genel.md#shipping-agent) | Code ile eşleşir |
| `Invoice Disc. Code` | [`Customer`](#customer) | No. ile eşleşir |
| `Customer Disc. Group` | [`Customer Discount Group`](07-fiyat.md#customer-discount-group) | Code ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Bill-to Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Location Code` | [`Location`](08-stok.md#location) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Cash Flow Payment Terms Code` | [`Payment Terms`](#payment-terms) | Code ile eşleşir |
| `Responsibility Center` | [`Responsibility Center`](08-stok.md#responsibility-center) | Code ile eşleşir |
| `Shipping Agent Service Code` | [`Shipping Agent Services`](20-genel.md#shipping-agent-services) | Code ile eşleşir; Shipping Agent Code = Shipping Agent Code |
| `Base Calendar Code` | [`Base Calendar`](20-genel.md#base-calendar) | Code ile eşleşir |
| `Service Zone Code` | [`Service Zone`](15-servis.md#service-zone) | Code ile eşleşir |
| `Default Trans. Type` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Default Trans. Type - Return` | [`Transaction Type`](20-genel.md#transaction-type) | Code ile eşleşir |
| `Def. Transport Method` | [`Transport Method`](20-genel.md#transport-method) | Code ile eşleşir |

## Cust. Invoice Disc.

Müşteri fatura iskontosu koşulları

> Tablo numarası 19. SQL adı: Business Central'da `[ŞİRKET ADI$Cust_ Invoice Disc_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Cust_ Invoice Disc_]`.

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

## Payment Terms

Ödeme koşulları (vade ve peşin iskontosu)

> Tablo numarası 3. SQL adı: Business Central'da `[ŞİRKET ADI$Payment Terms$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payment Terms]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Due Date Calculation` | DateFormula |  | Vade hesaplama formülü | 2 |
| `Discount Date Calculation` | DateFormula |  | İskonto tarihi hesaplama formülü | 3 |
| `Discount %` | Decimal |  | İskonto (%) | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Calc. Pmt. Disc. on Cr. Memos` | Boolean |  | Alacak dekontunda da peşin iskontosu hesapla | 6 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 8 |

## Payment Term Translation

Ödeme koşulu açıklamalarının çevirileri

> Tablo numarası 462. SQL adı: Business Central'da `[ŞİRKET ADI$Payment Term Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payment Term Translation]`.

**Birincil anahtar:** `Payment Term`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Payment Term` | Code | 10 | Ödeme koşulu | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Description` | Text | 100 | Açıklama | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Payment Term` | [`Payment Terms`](#payment-terms) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Reminder Terms

İhtar (ödeme hatırlatma) koşulları

> Tablo numarası 292. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Terms$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Terms]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Post Interest` | Boolean |  | Faizi muhasebeleştir | 3 |
| `Post Additional Fee` | Boolean |  | Ek ücreti muhasebeleştir | 4 |
| `Max. No. of Reminders` | Integer |  | En çok ihtar sayısı | 5 |
| `Minimum Amount (LCY)` | Decimal |  | En az tutar, yerel para biriminde | 6 |
| `Post Add. Fee per Line` | Boolean |  | Satır başına ek ücreti muhasebeleştir | 7 |
| `Note About Line Fee on Report` | Text | 150 | Satır ücretiyle ilgili rapor notu | 8 |
| `Reminder Attachment Text` | Guid |  | İhtar eki metni | 20 |
| `Reminder Email Text` | Guid |  | İhtar e-postası metni | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reminder Attachment Text` | [`Reminder Attachment Text`](#reminder-attachment-text) | Id ile eşleşir |
| `Reminder Email Text` | [`Reminder Email Text`](#reminder-email-text) | Id ile eşleşir |

## Reminder Level

İhtar düzeyleri

> Tablo numarası 293. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Level$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Level]`.

**Birincil anahtar:** `Reminder Terms Code`, `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 1 |
| `No.` | Integer |  | Numara | 2 |
| `Grace Period` | DateFormula |  | Ek süre | 3 |
| `Additional Fee (LCY)` | Decimal |  | Ek ücret, yerel para biriminde | 4 |
| `Calculate Interest` | Boolean |  | Faiz hesaplansın | 5 |
| `Due Date Calculation` | DateFormula |  | Vade hesaplama formülü | 6 |
| `Add. Fee per Line Amount (LCY)` | Decimal |  | Satır başına ek ücret tutarı, yerel para biriminde | 7 |
| `Add. Fee per Line Description` | Text | 100 | Satır başına ek ücret açıklaması | 8 |
| `Add. Fee Calculation Type` | Option |  | Ek ücret hesaplama türü (0 Sabit, 1 Tek, değişken, 2 Birikimli, değişken) | 9 |
| `Reminder Attachment Text` | Guid |  | İhtar eki metni | 20 |
| `Reminder Email Text` | Guid |  | İhtar e-postası metni | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Code ile eşleşir |
| `Reminder Attachment Text` | [`Reminder Attachment Text`](#reminder-attachment-text) | Id ile eşleşir |
| `Reminder Email Text` | [`Reminder Email Text`](#reminder-email-text) | Id ile eşleşir |

## Reminder Text

İhtar mektubu metinleri

> Tablo numarası 294. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Text$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Text]`.

**Birincil anahtar:** `Reminder Terms Code`, `Reminder Level`, `Position`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 1 |
| `Reminder Level` | Integer |  | İhtar düzeyi | 2 |
| `Position` | Enum |  | Metnin yeri (0 Başta, 1 Sonda, 2 E-posta gövdesi) | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Text` | Text | 100 | Metin | 5 |
| `Email Text` | Blob |  | E-posta metni | 55 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Code ile eşleşir |
| `Reminder Level` | [`Reminder Level`](#reminder-level) | No. ile eşleşir; Reminder Terms Code = Reminder Terms Code |

## Reminder Header

Taslak ihtar başlıkları

> Tablo numarası 295. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `Post Code` | Code | 20 | Posta kodu | 7 |
| `City` | Text | 30 | İl/ilçe | 8 |
| `County` | Text | 30 | Bölge/eyalet | 9 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 10 |
| `Language Code` | Code | 10 | Dil kodu | 11 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 12 |
| `Contact` | Text | 100 | İlgili kişi | 13 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 14 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 15 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 16 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 17 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 18 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 19 |
| `Reason Code` | Code | 10 | Neden kodu | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Document Date` | Date |  | Belge tarihi | 22 |
| `Due Date` | Date |  | Vade tarihi | 23 |
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 24 |
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 25 |
| `Post Interest` | Boolean |  | Faizi muhasebeleştir | 26 |
| `Post Additional Fee` | Boolean |  | Ek ücreti muhasebeleştir | 27 |
| `Reminder Level` | Integer |  | İhtar düzeyi | 28 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 29 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Reminder Comment Line | 30 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Reminder Line | 31 |
| `Interest Amount` | Decimal |  | Faiz tutarı; FlowField, SQL'de yok, kaynağı Reminder Line | 32 |
| `Additional Fee` | Decimal |  | Ek ücret; FlowField, SQL'de yok, kaynağı Reminder Line | 33 |
| `VAT Amount` | Decimal |  | KDV tutarı; FlowField, SQL'de yok, kaynağı Reminder Line | 34 |
| `No. Series` | Code | 20 | Numara serisi | 37 |
| `Issuing No. Series` | Code | 20 | Kesinleşen belge numara serisi | 38 |
| `Issuing No.` | Code | 20 | Kesinleşen belge numarası | 39 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 41 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 42 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 43 |
| `Use Header Level` | Boolean |  | Başlıktaki ihtar düzeyini kullan | 44 |
| `Add. Fee per Line` | Decimal |  | Satır başına ek ücret; FlowField, SQL'de yok, kaynağı Reminder Line | 45 |
| `Post Add. Fee per Line` | Boolean |  | Satır başına ek ücreti muhasebeleştir | 46 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 47 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 54 |
| `Email Text` | Blob |  | E-posta metni | 55 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 163 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Reminder Automation Code` | Code | 50 | İhtar otomasyonu kodu | 500 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Code ile eşleşir |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Code ile eşleşir |
| `Reminder Level` | [`Reminder Level`](#reminder-level) | No. ile eşleşir; Reminder Terms Code = Reminder Terms Code |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Issuing No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Reminder Automation Code` | [`Reminder Action Group`](#reminder-action-group) | Code ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Reminder Line

Taslak ihtar satırları

> Tablo numarası 296. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Line]`.

**Birincil anahtar:** `Reminder No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Reminder No.` | Code | 20 | İhtar numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Müşteri hareketi, 3 Satır ücreti) | 4 |
| `Entry No.` | Integer |  | Kayıt numarası | 5 |
| `No. of Reminders` | Integer |  | İhtar sayısı | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Document Date` | Date |  | Belge tarihi | 8 |
| `Due Date` | Date |  | Vade tarihi | 9 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 10 |
| `Document No.` | Code | 20 | Belge numarası | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Original Amount` | Decimal |  | İlk tutar | 13 |
| `Remaining Amount` | Decimal |  | Kalan tutar | 14 |
| `No.` | Code | 20 | Numara | 15 |
| `Amount` | Decimal |  | Tutar | 16 |
| `Interest Rate` | Decimal |  | Faiz oranı | 17 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 18 |
| `VAT %` | Decimal |  | KDV oranı (%) | 19 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 20 |
| `VAT Amount` | Decimal |  | KDV tutarı | 21 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 22 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 23 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 24 |
| `Line Type` | Enum |  | Satır türü (0 İhtar satırı, 1 Vadesi gelmedi, 2 Baş metni, 3 Son metni, 4 Yuvarlama, 5 Beklemede, 6 Ek ücret, 7 Satır ücreti) | 25 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 26 |
| `Applies-to Document Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 27 |
| `Applies-to Document No.` | Code | 20 | Kapatılacak belge numarası | 28 |
| `Detailed Interest Rates Entry` | Boolean |  | Ayrıntılı faiz oranı satırı | 30 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reminder No.` | [`Reminder Header`](#reminder-header) | No. ile eşleşir |
| `Attached to Line No.` | [`Reminder Line`](#reminder-line) | Line No. ile eşleşir; Reminder No. = Reminder No. |
| `Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |

## Issued Reminder Header

Kesinleşen ihtar başlıkları

> Tablo numarası 297. SQL adı: Business Central'da `[ŞİRKET ADI$Issued Reminder Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Issued Reminder Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `Post Code` | Code | 20 | Posta kodu | 7 |
| `City` | Text | 30 | İl/ilçe | 8 |
| `County` | Text | 30 | Bölge/eyalet | 9 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 10 |
| `Language Code` | Code | 10 | Dil kodu | 11 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 12 |
| `Contact` | Text | 100 | İlgili kişi | 13 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 14 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 15 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 16 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 17 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 18 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 19 |
| `Reason Code` | Code | 10 | Neden kodu | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Document Date` | Date |  | Belge tarihi | 22 |
| `Due Date` | Date |  | Vade tarihi | 23 |
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 24 |
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 25 |
| `Interest Posted` | Boolean |  | Faiz muhasebeleşti | 26 |
| `Additional Fee Posted` | Boolean |  | Ek ücret muhasebeleşti | 27 |
| `Reminder Level` | Integer |  | İhtar düzeyi | 28 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 29 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Reminder Comment Line | 30 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Issued Reminder Line | 31 |
| `Interest Amount` | Decimal |  | Faiz tutarı; FlowField, SQL'de yok, kaynağı Issued Reminder Line | 32 |
| `Additional Fee` | Decimal |  | Ek ücret; FlowField, SQL'de yok, kaynağı Issued Reminder Line | 33 |
| `VAT Amount` | Decimal |  | KDV tutarı; FlowField, SQL'de yok, kaynağı Issued Reminder Line | 34 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 35 |
| `User ID` | Code | 50 | Kullanıcı | 36 |
| `No. Series` | Code | 20 | Numara serisi | 37 |
| `Pre-Assigned No. Series` | Code | 20 | Taslak belgenin numara serisi | 38 |
| `Pre-Assigned No.` | Code | 20 | Taslak belge numarası | 39 |
| `Source Code` | Code | 10 | Kaynak kodu | 40 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 41 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 42 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 43 |
| `Add. Fee per Line` | Decimal |  | Satır başına ek ücret; FlowField, SQL'de yok, kaynağı Issued Reminder Line | 44 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 47 |
| `Canceled` | Boolean |  | İptal edildi | 50 |
| `Canceled By` | Code | 50 | İptal eden kullanıcı | 51 |
| `Canceled Date` | Date |  | İptal tarihi | 52 |
| `Canceled By Document No.` | Code | 20 | İptal eden belge numarası | 53 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 54 |
| `Email Text` | Blob |  | E-posta metni | 55 |
| `Sent For Current Level` | Boolean |  | Bu düzey için gönderildi | 56 |
| `Last Email Sent Date Time` | DateTime |  | Son e-posta gönderim zamanı | 57 |
| `Total Email Sent Count` | Integer |  | Gönderilen toplam e-posta sayısı | 58 |
| `Last Level Email Sent Count` | Integer |  | Son düzeyde gönderilen e-posta sayısı | 59 |
| `Email Sent Level` | Integer |  | E-posta gönderilen düzey | 60 |
| `Failed Email Outbox Entry No.` | BigInteger |  | Gönderilemeyen e-postanın kayıt numarası | 61 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 163 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Reminder Automation Code` | Code | 50 | İhtar otomasyonu kodu | 500 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Code ile eşleşir |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Code ile eşleşir |
| `Reminder Level` | [`Reminder Level`](#reminder-level) | No. ile eşleşir; Reminder Terms Code = Reminder Terms Code |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Canceled By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Reminder Automation Code` | [`Reminder Action Group`](#reminder-action-group) | Code ile eşleşir |

## Issued Reminder Line

Kesinleşen ihtar satırları

> Tablo numarası 298. SQL adı: Business Central'da `[ŞİRKET ADI$Issued Reminder Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Issued Reminder Line]`.

**Birincil anahtar:** `Reminder No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Reminder No.` | Code | 20 | İhtar numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 3 |
| `Type` | Enum |  | Tür (0 boş, 1 Ana hesap, 2 Müşteri hareketi, 3 Satır ücreti) | 4 |
| `Entry No.` | Integer |  | Kayıt numarası | 5 |
| `No. of Reminders` | Integer |  | İhtar sayısı | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Document Date` | Date |  | Belge tarihi | 8 |
| `Due Date` | Date |  | Vade tarihi | 9 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 10 |
| `Document No.` | Code | 20 | Belge numarası | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Original Amount` | Decimal |  | İlk tutar | 13 |
| `Remaining Amount` | Decimal |  | Kalan tutar | 14 |
| `No.` | Code | 20 | Numara | 15 |
| `Amount` | Decimal |  | Tutar | 16 |
| `Interest Rate` | Decimal |  | Faiz oranı | 17 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 18 |
| `VAT %` | Decimal |  | KDV oranı (%) | 19 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 20 |
| `VAT Amount` | Decimal |  | KDV tutarı | 21 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 22 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 23 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 24 |
| `Line Type` | Enum |  | Satır türü (0 İhtar satırı, 1 Vadesi gelmedi, 2 Baş metni, 3 Son metni, 4 Yuvarlama, 5 Beklemede, 6 Ek ücret, 7 Satır ücreti) | 25 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 26 |
| `Applies-To Document Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 27 |
| `Applies-To Document No.` | Code | 20 | Kapatılacak belge numarası | 28 |
| `Detailed Interest Rates Entry` | Boolean |  | Ayrıntılı faiz oranı satırı | 30 |
| `Canceled` | Boolean |  | İptal edildi | 50 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reminder No.` | [`Issued Reminder Header`](#issued-reminder-header) | No. ile eşleşir |
| `Attached to Line No.` | [`Issued Reminder Line`](#issued-reminder-line) | Line No. ile eşleşir; Reminder No. = Reminder No. |
| `Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |

## Reminder/Fin. Charge Entry

Müşteri hareketlerine uygulanan ihtar ve gecikme faizi geçmişi

> Tablo numarası 300. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder_Fin_ Charge Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder_Fin_ Charge Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Type` | Enum |  | Tür (0 İhtar, 1 Gecikme faizi belgesi) | 2 |
| `No.` | Code | 20 | Numara | 3 |
| `Reminder Level` | Integer |  | İhtar düzeyi | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Document Date` | Date |  | Belge tarihi | 6 |
| `Interest Posted` | Boolean |  | Faiz muhasebeleşti | 7 |
| `Interest Amount` | Decimal |  | Faiz tutarı | 8 |
| `Customer Entry No.` | Integer |  | Müşteri hareketi numarası | 9 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 10 |
| `Document No.` | Code | 20 | Belge numarası | 11 |
| `Remaining Amount` | Decimal |  | Kalan tutar | 12 |
| `Customer No.` | Code | 20 | Müşteri numarası | 13 |
| `User ID` | Code | 50 | Kullanıcı | 14 |
| `Due Date` | Date |  | Vade tarihi | 15 |
| `Canceled` | Boolean |  | İptal edildi | 50 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Issued Reminder Header`](#issued-reminder-header) | No. ile eşleşir; Type = Reminder iken |
| `No.` | [`Issued Fin. Charge Memo Header`](#issued-fin-charge-memo-header) | No. ile eşleşir; Type = Finance Charge Memo iken |
| `Customer Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir |
| `Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Finance Charge Terms

Gecikme faizi koşulları

> Tablo numarası 5. SQL adı: Business Central'da `[ŞİRKET ADI$Finance Charge Terms$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Finance Charge Terms]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Interest Rate` | Decimal |  | Faiz oranı | 2 |
| `Minimum Amount (LCY)` | Decimal |  | En az tutar, yerel para biriminde | 3 |
| `Additional Fee (LCY)` | Decimal |  | Ek ücret, yerel para biriminde | 5 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Interest Calculation Method` | Enum |  | Faiz hesaplama yöntemi (0 Ortalama günlük bakiye, 1 Vadesi gelen bakiye) | 8 |
| `Interest Period (Days)` | Integer |  | Faiz dönemi (gün) | 9 |
| `Grace Period` | DateFormula |  | Ek süre | 10 |
| `Due Date Calculation` | DateFormula |  | Vade hesaplama formülü | 11 |
| `Interest Calculation` | Option |  | Faiz hesaplama kapsamı (0 Açık kayıtlar, 1 Kapalı kayıtlar, 2 Bütün kayıtlar) | 12 |
| `Post Interest` | Boolean |  | Faizi muhasebeleştir | 13 |
| `Post Additional Fee` | Boolean |  | Ek ücreti muhasebeleştir | 14 |
| `Line Description` | Text | 100 | Satır açıklaması | 15 |
| `Add. Line Fee in Interest` | Boolean |  | Satır ücretini faize kat | 16 |
| `Detailed Lines Description` | Text | 100 | Ayrıntı satırı açıklaması | 30 |

## Finance Charge Interest Rate

Tarihe göre gecikme faizi oranları

> Tablo numarası 572. SQL adı: Business Central'da `[ŞİRKET ADI$Finance Charge Interest Rate$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Finance Charge Interest Rate]`.

**Birincil anahtar:** `Fin. Charge Terms Code`, `Start Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 1 |
| `Start Date` | Date |  | Başlangıç tarihi | 2 |
| `Interest Rate` | Decimal |  | Faiz oranı | 3 |
| `Interest Period (Days)` | Integer |  | Faiz dönemi (gün) | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Code ile eşleşir |

## Finance Charge Memo Header

Taslak gecikme faizi belgesi başlıkları

> Tablo numarası 302. SQL adı: Business Central'da `[ŞİRKET ADI$Finance Charge Memo Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Finance Charge Memo Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `Post Code` | Code | 20 | Posta kodu | 7 |
| `City` | Text | 30 | İl/ilçe | 8 |
| `County` | Text | 30 | Bölge/eyalet | 9 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 10 |
| `Language Code` | Code | 10 | Dil kodu | 11 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 12 |
| `Contact` | Text | 100 | İlgili kişi | 13 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 14 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 15 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 16 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 17 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 18 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 19 |
| `Reason Code` | Code | 10 | Neden kodu | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Document Date` | Date |  | Belge tarihi | 22 |
| `Due Date` | Date |  | Vade tarihi | 23 |
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 25 |
| `Post Interest` | Boolean |  | Faizi muhasebeleştir | 26 |
| `Post Additional Fee` | Boolean |  | Ek ücreti muhasebeleştir | 27 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 29 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Fin. Charge Comment Line | 30 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Finance Charge Memo Line | 31 |
| `Interest Amount` | Decimal |  | Faiz tutarı; FlowField, SQL'de yok, kaynağı Finance Charge Memo Line | 32 |
| `Additional Fee` | Decimal |  | Ek ücret; FlowField, SQL'de yok, kaynağı Finance Charge Memo Line | 33 |
| `VAT Amount` | Decimal |  | KDV tutarı; FlowField, SQL'de yok, kaynağı Finance Charge Memo Line | 34 |
| `No. Series` | Code | 20 | Numara serisi | 37 |
| `Issuing No. Series` | Code | 20 | Kesinleşen belge numara serisi | 38 |
| `Issuing No.` | Code | 20 | Kesinleşen belge numarası | 39 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 41 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 42 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 43 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 44 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 54 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 163 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Assigned User ID` | Code | 50 | Atanan kullanıcı | 9000 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir; Country/Region Code = '' iken |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir; Country/Region Code = '' iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Code ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Issuing No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Assigned User ID` | [`User Setup`](21-sistem.md#user-setup) | User ID ile eşleşir |

## Finance Charge Memo Line

Taslak gecikme faizi belgesi satırları

> Tablo numarası 303. SQL adı: Business Central'da `[ŞİRKET ADI$Finance Charge Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Finance Charge Memo Line]`.

**Birincil anahtar:** `Finance Charge Memo No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Finance Charge Memo No.` | Code | 20 | Gecikme faizi belgesi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 3 |
| `Type` | Option |  | Tür (0 boş, 1 Ana hesap, 2 Müşteri hareketi) | 4 |
| `Entry No.` | Integer |  | Kayıt numarası | 5 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Document Date` | Date |  | Belge tarihi | 8 |
| `Due Date` | Date |  | Vade tarihi | 9 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 10 |
| `Document No.` | Code | 20 | Belge numarası | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Original Amount` | Decimal |  | İlk tutar | 13 |
| `Remaining Amount` | Decimal |  | Kalan tutar | 14 |
| `No.` | Code | 20 | Numara | 15 |
| `Amount` | Decimal |  | Tutar | 16 |
| `Interest Rate` | Decimal |  | Faiz oranı | 17 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 18 |
| `VAT %` | Decimal |  | KDV oranı (%) | 19 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 20 |
| `VAT Amount` | Decimal |  | KDV tutarı | 21 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 22 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 23 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 24 |
| `Line Type` | Option |  | Satır türü (0 Gecikme faizi satırı, 1 Baş metni, 2 Son metni, 3 Yuvarlama) | 25 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 26 |
| `Detailed Interest Rates Entry` | Boolean |  | Ayrıntılı faiz oranı satırı | 30 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Finance Charge Memo No.` | [`Finance Charge Memo Header`](#finance-charge-memo-header) | No. ile eşleşir |
| `Attached to Line No.` | [`Finance Charge Memo Line`](#finance-charge-memo-line) | Line No. ile eşleşir; Finance Charge Memo No. = Finance Charge Memo No. |
| `Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |

## Issued Fin. Charge Memo Header

Kesinleşen gecikme faizi belgesi başlıkları

> Tablo numarası 304. SQL adı: Business Central'da `[ŞİRKET ADI$Issued Fin_ Charge Memo Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Issued Fin_ Charge Memo Header]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Customer No.` | Code | 20 | Müşteri numarası | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Name 2` | Text | 50 | Adın devamı | 4 |
| `Address` | Text | 100 | Adres | 5 |
| `Address 2` | Text | 50 | Adresin devamı | 6 |
| `Post Code` | Code | 20 | Posta kodu | 7 |
| `City` | Text | 30 | İl/ilçe | 8 |
| `County` | Text | 30 | Bölge/eyalet | 9 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 10 |
| `Language Code` | Code | 10 | Dil kodu | 11 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 12 |
| `Contact` | Text | 100 | İlgili kişi | 13 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 14 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 15 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 16 |
| `Customer Posting Group` | Code | 20 | Müşteri muhasebe grubu | 17 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 18 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 19 |
| `Reason Code` | Code | 10 | Neden kodu | 20 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 21 |
| `Document Date` | Date |  | Belge tarihi | 22 |
| `Due Date` | Date |  | Vade tarihi | 23 |
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 25 |
| `Interest Posted` | Boolean |  | Faiz muhasebeleşti | 26 |
| `Additional Fee Posted` | Boolean |  | Ek ücret muhasebeleşti | 27 |
| `Posting Description` | Text | 100 | Kayıt açıklaması | 29 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Fin. Charge Comment Line | 30 |
| `Remaining Amount` | Decimal |  | Kalan tutar; FlowField, SQL'de yok, kaynağı Issued Fin. Charge Memo Line | 31 |
| `Interest Amount` | Decimal |  | Faiz tutarı; FlowField, SQL'de yok, kaynağı Issued Fin. Charge Memo Line | 32 |
| `Additional Fee` | Decimal |  | Ek ücret; FlowField, SQL'de yok, kaynağı Issued Fin. Charge Memo Line | 33 |
| `VAT Amount` | Decimal |  | KDV tutarı; FlowField, SQL'de yok, kaynağı Issued Fin. Charge Memo Line | 34 |
| `No. Printed` | Integer |  | Yazdırılma sayısı | 35 |
| `User ID` | Code | 50 | Kullanıcı | 36 |
| `No. Series` | Code | 20 | Numara serisi | 37 |
| `Pre-Assigned No. Series` | Code | 20 | Taslak belgenin numara serisi | 38 |
| `Pre-Assigned No.` | Code | 20 | Taslak belge numarası | 39 |
| `Source Code` | Code | 10 | Kaynak kodu | 40 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 41 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 42 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 43 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 44 |
| `Canceled` | Boolean |  | İptal edildi | 50 |
| `Canceled By` | Code | 50 | İptal eden kullanıcı | 51 |
| `Canceled Date` | Date |  | İptal tarihi | 52 |
| `Canceled By Document No.` | Code | 20 | İptal eden belge numarası | 53 |
| `Format Region` | Text | 80 | Sayı ve tarih biçimi bölgesi | 54 |
| `Company Bank Account Code` | Code | 20 | Şirketin banka hesabı kodu | 163 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Customer No.` | [`Customer`](#customer) | No. ile eşleşir |
| `Post Code` | [`Post Code`](20-genel.md#post-code) | anahtarla eşleşir |
| `City` | [`Post Code`](20-genel.md#post-code) | City ile eşleşir |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](01-finans.md#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Customer Posting Group` | [`Customer Posting Group`](#customer-posting-group) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](01-finans.md#gen-business-posting-group) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Pre-Assigned No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Canceled By` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Company Bank Account Code` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Currency Code = Currency Code |
| `Dimension Set ID` | [`Dimension Set Entry`](01-finans.md#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Issued Fin. Charge Memo Line

Kesinleşen gecikme faizi belgesi satırları

> Tablo numarası 305. SQL adı: Business Central'da `[ŞİRKET ADI$Issued Fin_ Charge Memo Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Issued Fin_ Charge Memo Line]`.

**Birincil anahtar:** `Finance Charge Memo No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Finance Charge Memo No.` | Code | 20 | Gecikme faizi belgesi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Attached to Line No.` | Integer |  | Bağlı olduğu satır numarası | 3 |
| `Type` | Option |  | Tür (0 boş, 1 Ana hesap, 2 Müşteri hareketi) | 4 |
| `Entry No.` | Integer |  | Kayıt numarası | 5 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Document Date` | Date |  | Belge tarihi | 8 |
| `Due Date` | Date |  | Vade tarihi | 9 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 10 |
| `Document No.` | Code | 20 | Belge numarası | 11 |
| `Description` | Text | 100 | Açıklama | 12 |
| `Original Amount` | Decimal |  | İlk tutar | 13 |
| `Remaining Amount` | Decimal |  | Kalan tutar | 14 |
| `No.` | Code | 20 | Numara | 15 |
| `Amount` | Decimal |  | Tutar | 16 |
| `Interest Rate` | Decimal |  | Faiz oranı | 17 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 18 |
| `VAT %` | Decimal |  | KDV oranı (%) | 19 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 20 |
| `VAT Amount` | Decimal |  | KDV tutarı | 21 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 22 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 23 |
| `VAT Identifier` | Code | 20 | KDV tanımlayıcısı | 24 |
| `Line Type` | Option |  | Satır türü (0 Gecikme faizi satırı, 1 Baş metni, 2 Son metni, 3 Yuvarlama) | 25 |
| `VAT Clause Code` | Code | 20 | KDV açıklama maddesi kodu | 26 |
| `Detailed Interest Rates Entry` | Boolean |  | Ayrıntılı faiz oranı satırı | 30 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 101 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Finance Charge Memo No.` | [`Issued Fin. Charge Memo Header`](#issued-fin-charge-memo-header) | No. ile eşleşir |
| `Attached to Line No.` | [`Issued Fin. Charge Memo Line`](#issued-fin-charge-memo-line) | Line No. ile eşleşir; Finance Charge Memo No. = Finance Charge Memo No. |
| `Entry No.` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir |
| `No.` | [`Standard Text`](20-genel.md#standard-text) | Code ile eşleşir; Type = boş iken |
| `No.` | [`G/L Account`](01-finans.md#gl-account) | No. ile eşleşir; Type = G/L Account iken |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](01-finans.md#gen-product-posting-group) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `VAT Clause Code` | [`VAT Clause`](17-kdv-vergi.md#vat-clause) | Code ile eşleşir |

## Additional Fee Setup

İhtar düzeyine göre kademeli ek ücretler

> Tablo numarası 1050. SQL adı: Business Central'da `[ŞİRKET ADI$Additional Fee Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Additional Fee Setup]`.

**Birincil anahtar:** `Reminder Terms Code`, `Reminder Level No.`, `Charge Per Line`, `Currency Code`, `Threshold Remaining Amount`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Charge Per Line` | Boolean |  | Ücret satır başına mı | 1 |
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 2 |
| `Reminder Level No.` | Integer |  | İhtar düzeyi numarası | 3 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 4 |
| `Threshold Remaining Amount` | Decimal |  | Ücretin başladığı kalan tutar eşiği | 5 |
| `Additional Fee Amount` | Decimal |  | Ek ücret tutarı | 6 |
| `Additional Fee %` | Decimal |  | Ek ücret oranı (%) | 7 |
| `Min. Additional Fee Amount` | Decimal |  | En az ek ücret tutarı | 8 |
| `Max. Additional Fee Amount` | Decimal |  | En çok ek ücret tutarı | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Code ile eşleşir |
| `Reminder Level No.` | [`Reminder Level`](#reminder-level) | No. ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Currency for Reminder Level

İhtar düzeyinin para birimine göre ek ücretleri

> Tablo numarası 329. SQL adı: Business Central'da `[ŞİRKET ADI$Currency for Reminder Level$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Currency for Reminder Level]`.

**Birincil anahtar:** `Reminder Terms Code`, `No.`, `Currency Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 1 |
| `No.` | Integer |  | Numara | 2 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 3 |
| `Additional Fee` | Decimal |  | Ek ücret | 4 |
| `Add. Fee per Line` | Decimal |  | Satır başına ek ücret | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Currency for Fin. Charge Terms

Gecikme faizi koşulunun para birimine göre ek ücretleri

> Tablo numarası 328. SQL adı: Business Central'da `[ŞİRKET ADI$Currency for Fin_ Charge Terms$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Currency for Fin_ Charge Terms]`.

**Birincil anahtar:** `Fin. Charge Terms Code`, `Currency Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 1 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 2 |
| `Additional Fee` | Decimal |  | Ek ücret | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Code ile eşleşir |
| `Currency Code` | [`Currency`](01-finans.md#currency) | Code ile eşleşir |

## Reminder Terms Translation

İhtar koşulu metinlerinin çevirileri

> Tablo numarası 1052. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Terms Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Terms Translation]`.

**Birincil anahtar:** `Reminder Terms Code`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Note About Line Fee on Report` | Text | 150 | Satır ücretiyle ilgili rapor notu | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reminder Terms Code` | [`Reminder Terms`](#reminder-terms) | Code ile eşleşir |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Finance Charge Text

Gecikme faizi belgesinin baş ve son metinleri

> Tablo numarası 301. SQL adı: Business Central'da `[ŞİRKET ADI$Finance Charge Text$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Finance Charge Text]`.

**Birincil anahtar:** `Fin. Charge Terms Code`, `Position`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Fin. Charge Terms Code` | Code | 10 | Gecikme faizi koşulu kodu | 1 |
| `Position` | Option |  | Metnin yeri (0 Başta, 1 Sonda) | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Text` | Text | 100 | Metin | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Fin. Charge Terms Code` | [`Finance Charge Terms`](#finance-charge-terms) | Code ile eşleşir |

## Reminder Comment Line

İhtarların yorumları

> Tablo numarası 299. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Comment Line]`.

**Birincil anahtar:** `Type`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 İhtar, 1 Düzenlenmiş ihtar) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Reminder Header`](#reminder-header) | No. ile eşleşir; Type = Reminder iken |
| `No.` | [`Issued Reminder Header`](#issued-reminder-header) | No. ile eşleşir; Type = Issued Reminder iken |

## Fin. Charge Comment Line

Gecikme faizi belgelerinin yorumları

> Tablo numarası 306. SQL adı: Business Central'da `[ŞİRKET ADI$Fin_ Charge Comment Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fin_ Charge Comment Line]`.

**Birincil anahtar:** `Type`, `No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Option |  | Tür (0 Gecikme faizi belgesi, 1 Düzenlenmiş gecikme faizi belgesi) | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Code` | Code | 10 | Kod | 5 |
| `Comment` | Text | 80 | Yorum | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `No.` | [`Finance Charge Memo Header`](#finance-charge-memo-header) | No. ile eşleşir; Type = Finance Charge Memo iken |
| `No.` | [`Issued Fin. Charge Memo Header`](#issued-fin-charge-memo-header) | No. ile eşleşir; Type = Issued Finance Charge Memo iken |

## Reminder Attachment Text

İhtar mektubu metinleri (dile göre)

> Tablo numarası 502. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Attachment Text$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Attachment Text]`.

**Birincil anahtar:** `Id`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Guid |  | Kayıt kimliği (GUID) | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Source Type` | Enum |  | Kaynak türü (0 İhtar koşulu, 1 İhtar düzeyi) | 3 |
| `File Name` | Text | 100 | Dosya adı | 4 |
| `Beginning Line` | Text | 100 | Başlangıç satırı; kaldırılacak | 5 |
| `Inline Fee Description` | Text | 100 | Satır ücreti açıklaması | 6 |
| `Ending Line` | Text | 100 | Bitiş satırı; kaldırılacak | 7 |
| `Beginning Lines` | Boolean |  | Başlangıç satırları; FlowField, SQL'de yok, kaynağı Reminder Attachment Text Line | 10 |
| `Ending Lines` | Boolean |  | Bitiş satırları; FlowField, SQL'de yok, kaynağı Reminder Attachment Text Line | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Reminder Attachment Text Line

İhtar mektubunun satırları

> Tablo numarası 504. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Attachment Text Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Attachment Text Line]`.

**Birincil anahtar:** `Id`, `Language Code`, `Position`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Guid |  | Kayıt kimliği (GUID) | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Position` | Option |  | Metnin yeri (0 boş, 1 Bitiş satırı) | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Text` | Text | 100 | Metin | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Reminder Email Text

İhtar e-postası metinleri (dile göre)

> Tablo numarası 503. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Email Text$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Email Text]`.

**Birincil anahtar:** `Id`, `Language Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Guid |  | Kayıt kimliği (GUID) | 1 |
| `Language Code` | Code | 10 | Dil kodu | 2 |
| `Source Type` | Enum |  | Kaynak türü (0 İhtar koşulu, 1 İhtar düzeyi) | 3 |
| `Subject` | Text | 128 | Konu | 4 |
| `Greeting` | Text | 128 | Selamlama metni | 5 |
| `Body Text` | Blob |  | E-posta gövdesi | 6 |
| `Closing` | Text | 128 | Kapanış metni | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |

## Reminder Action Group

İhtar otomasyonları

> Tablo numarası 6751. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Action Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Action Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 50 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Schedule` | Enum |  | Zamanlama (0 Elle, 1 Haftalık, 2 Aylık, 3 Özel zamanlama) | 3 |
| `Start DateTime` | DateTime |  | Başlangıç zamanı | 4 |
| `Next Run Date Formula` | DateFormula |  | Sonraki çalışma tarihi formülü | 6 |
| `Blocked` | Boolean |  | Bloke | 7 |
| `Reminder Terms` | Blob |  | İhtar koşulları | 12 |

## Reminder Action

İhtar otomasyonunun adımları (oluştur, kesinleştir, gönder)

> Tablo numarası 6750. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Action$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Action]`.

**Birincil anahtar:** `Reminder Action Group Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Type` | Enum |  | Tür (0 İhtar oluştur, 1 İhtarı düzenle, 2 İhtarı gönder) | 1 |
| `Reminder Action Group Code` | Code | 50 | İhtar eylem grubu kodu | 2 |
| `Code` | Code | 50 | Kod | 3 |
| `Order` | Integer |  | Sıra | 8 |
| `Stop on Error` | Boolean |  | Hatada dur | 9 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Reminder Action Group Code` | [`Reminder Action Group`](#reminder-action-group) | Code ile eşleşir |

## Create Reminders Setup

İhtar oluşturma adımının ayarları

> Tablo numarası 6757. SQL adı: Business Central'da `[ŞİRKET ADI$Create Reminders Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Create Reminders Setup]`.

**Birincil anahtar:** `Code`, `Action Group Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 50 | Kod | 1 |
| `Action Group Code` | Code | 50 | Eylem grubu kodu | 2 |
| `Description` | Text | 50 | Açıklama | 3 |
| `Only Overdue Amount Entries` | Boolean |  | Yalnızca vadesi geçen kayıtlar | 10 |
| `Include Entries On Hold` | Boolean |  | Beklemedeki kayıtları da al | 11 |
| `Set Header Level to all Lines` | Boolean |  | Başlık düzeyini bütün satırlara uygula | 12 |
| `Customer Filter` | Blob |  | Müşteri süzgeci | 20 |
| `Ledger Entries Filter` | Blob |  | İhtar oluşturulacak hareketlerin süzgeci | 21 |
| `Issue Fee Ledg. Entries Filter` | Blob |  | Ücret uygulanacak hareketlerin süzgeci | 22 |

## Issue Reminders Setup

İhtar kesinleştirme adımının ayarları

> Tablo numarası 6756. SQL adı: Business Central'da `[ŞİRKET ADI$Issue Reminders Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Issue Reminders Setup]`.

**Birincil anahtar:** `Code`, `Action Group Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 50 | Kod | 1 |
| `Action Group Code` | Code | 50 | Eylem grubu kodu | 2 |
| `Description` | Text | 50 | Açıklama | 3 |
| `Replace Posting Date` | Option |  | Kayıt tarihini değiştir (0 boş, 1 İhtardaki tarih, 2 Çalışma tarihi) | 10 |
| `Replace Posting Date formula` | DateFormula |  | Yeni kayıt tarihi formülü | 11 |
| `Replace VAT Date` | Option |  | KDV tarihini değiştir (0 boş, 1 İhtardaki tarih, 2 Çalışma tarihi) | 12 |
| `Replace VAT Date formula` | DateFormula |  | Yeni KDV tarihi formülü | 13 |
| `Reminder Filter` | Blob |  | İhtar süzgeci | 20 |
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 21 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 22 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](01-finans.md#gen-journal-template) | Name ile eşleşir |

## Send Reminders Setup

İhtar gönderme adımının ayarları

> Tablo numarası 6755. SQL adı: Business Central'da `[ŞİRKET ADI$Send Reminders Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Send Reminders Setup]`.

**Birincil anahtar:** `Code`, `Action Group Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 50 | Kod | 1 |
| `Action Group Code` | Code | 50 | Eylem grubu kodu | 2 |
| `Description` | Text | 50 | Açıklama | 3 |
| `Send by Email` | Boolean |  | E-postayla gönder | 10 |
| `Print` | Boolean |  | Yazdır | 11 |
| `Use Document Sending Profile` | Boolean |  | Belge gönderme profilini kullan | 12 |
| `Log Interaction` | Boolean |  | Etkileşim kaydı oluştur | 13 |
| `Show Amounts Not Due` | Boolean |  | Vadesi gelmemiş tutarları göster | 14 |
| `Show Multiple Interest Rates` | Boolean |  | Birden çok faiz oranını göster | 15 |
| `Attach Invoice Documents` | Option |  | Fatura belgelerini ekle (0 Hayır, 1 Yalnızca vadesi geçen, 2 Hepsi) | 16 |
| `Send Multiple Times Per Level` | Boolean |  | Aynı düzeyde birden çok gönder | 17 |
| `Minimum Time Between Sending` | Duration |  | İki gönderim arasındaki en az süre | 18 |
| `Reminder Filter` | Blob |  | İhtar süzgeci | 20 |

## Reminder Action Group Log

İhtar otomasyonu çalıştırma günlüğü

> Tablo numarası 6753. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Action Group Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Action Group Log]`.

**Birincil anahtar:** `Run Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Run Id` | Integer |  | Çalıştırma numarası | 1 |
| `Reminder Action Group ID` | Code | 50 | İhtar eylem grubu | 3 |
| `Status` | Enum |  | Durum (0 boş, 1 Çalışıyor, 2 Başarısız, 3 Tamamlandı) | 10 |
| `Last Step ID` | Integer |  | Son tamamlanan adım | 11 |
| `Number of Errors` | Integer |  | Hata sayısı; FlowField, SQL'de yok, kaynağı Reminder Action Log; kaldırılacak | 15 |
| `Started On` | DateTime |  | Başlama zamanı | 16 |
| `Completed On` | DateTime |  | Bitiş zamanı | 17 |

## Reminder Action Log

İhtar otomasyonu adımlarının günlüğü

> Tablo numarası 6752. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Action Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Action Log]`.

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Integer |  | Kayıt numarası | 1 |
| `Run Id` | Integer |  | Çalıştırma numarası | 2 |
| `Reminder Action Group ID` | Code | 50 | İhtar eylem grubu | 3 |
| `Reminder Action ID` | Code | 50 | İhtar eylemi kodu | 4 |
| `Total Records Processed` | Integer |  | İşlenen toplam kayıt sayısı | 5 |
| `Total Errors` | Integer |  | Toplam hata sayısı; kaldırılacak | 6 |
| `Last Record Processed` | RecordId |  | İşlenen son kayıt | 7 |
| `Status` | Enum |  | Durum (0 boş, 1 Çalışıyor, 2 Başarısız, 3 Tamamlandı) | 10 |
| `Status summary` | Text | 1024 | Durum özeti | 11 |
| `Details` | Blob |  | Ayrıntı | 12 |
| `JobQueueID` | Guid |  | İş kuyruğu kaydı | 13 |

## Reminder Automation Error

İhtar otomasyonunun hataları

> Tablo numarası 6754. SQL adı: Business Central'da `[ŞİRKET ADI$Reminder Automation Error$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reminder Automation Error]`.

**Birincil anahtar:** `Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Id` | Integer |  | Kayıt numarası | 1 |
| `ReminderActionId` | Code | 50 | İhtar eylemi kodu | 2 |
| `Error Text` | Blob |  | Hata metni | 3 |
| `Error Call Stack` | Blob |  | Hata çağrı yığını | 4 |
| `Error Text Short` | Text | 1024 | Kısa hata metni | 5 |
| `Run Id` | Integer |  | Çalıştırma numarası | 6 |
| `Error Type` | Enum |  | Hata türü (1 İhtar oluşturulamadı, 2 İhtar düzenlenemedi, 3 İhtar gönderilemedi, 4 İhtar e-postayla gönderilemedi, 5 İhtar yazdırılamadı) | 7 |
| `Reminder Action Group Code` | Code | 50 | İhtar eylem grubu kodu | 8 |
| `Dismissed` | Boolean |  | Kapatıldı (yok sayıldı) | 10 |

## Line Fee Note on Report Hist.

Fatura üzerine basılan ek ücret notlarının geçmişi

> Tablo numarası 1053. SQL adı: Business Central'da `[ŞİRKET ADI$Line Fee Note on Report Hist_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Line Fee Note on Report Hist_]`.

**Birincil anahtar:** `Cust. Ledger Entry No`, `Due Date`, `Language Code`, `Reminder Terms Code`, `Reminder Level No`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Cust. Ledger Entry No` | Integer |  | Müşteri hareketi numarası | 1 |
| `Due Date` | Date |  | Vade tarihi | 2 |
| `Language Code` | Code | 10 | Dil kodu | 3 |
| `Reminder Terms Code` | Code | 10 | İhtar koşulu kodu | 4 |
| `Reminder Level No` | Integer |  | İhtar düzeyi numarası | 5 |
| `ReportText` | Text | 200 | Raporda basılan metin | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Cust. Ledger Entry No` | [`Cust. Ledger Entry`](#cust-ledger-entry) | Entry No. ile eşleşir; Entry No. = Cust. Ledger Entry No |
| `Language Code` | [`Language`](20-genel.md#language) | Code ile eşleşir |
