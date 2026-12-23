# Finans ve Genel Muhasebe Modülü

[← Ana sayfa](../README.md) · 87 tablo

| Tablo | Açıklama | Alan |
|---|---|---|
| [`G/L Account`](#gl-account) | Ana hesap kartı (hesap planı) | 77 |
| [`G/L Entry`](#gl-entry) | Muhasebe kayıtları (yevmiye satırları, defter-i kebir hareketleri) | 82 |
| [`G/L Register`](#gl-register) | Muhasebe kayıt defteri: her kayıt işleminin ilk ve son numaraları | 16 |
| [`Gen. Journal Line`](#gen-journal-line) | Henüz kaydedilmemiş genel günlük satırları (fiş, tahsilat, ödeme, virman) | 243 |
| [`Gen. Journal Batch`](#gen-journal-batch) | Genel günlük grupları | 20 |
| [`Gen. Journal Template`](#gen-journal-template) | Genel günlük şablonları | 31 |
| [`Gen. Jnl. Allocation`](#gen-jnl-allocation) | Yinelenen günlük satırlarının hesaplara dağıtımı | 25 |
| [`Posted Gen. Journal Batch`](#posted-gen-journal-batch) | Kaydedilmiş genel günlük gruplarının kopyası | 14 |
| [`Posted Gen. Journal Line`](#posted-gen-journal-line) | Kaydedilmiş genel günlük satırlarının kopyası | 202 |
| [`Standard General Journal`](#standard-general-journal) | Tekrar kullanılan standart günlük başlıkları | 3 |
| [`Standard General Journal Line`](#standard-general-journal-line) | Tekrar kullanılan standart günlük satırları | 75 |
| [`Reversal Entry`](#reversal-entry) | Ters kayıt işlemi sırasında hazırlanan satırlar | 31 |
| [`General Ledger Setup`](#general-ledger-setup) | Genel muhasebe kurulumu (tek satır) | 116 |
| [`General Posting Setup`](#general-posting-setup) | Genel muhasebe kayıt kurulumu: iş ve ürün grubuna göre satış, alış ve maliyet hesapları | 36 |
| [`Gen. Business Posting Group`](#gen-business-posting-group) | Genel iş muhasebe grupları (kiminle: yurt içi, ihracat vb.) | 4 |
| [`Gen. Product Posting Group`](#gen-product-posting-group) | Genel ürün muhasebe grupları (ne: mal, hizmet vb.) | 4 |
| [`G/L Account Category`](#gl-account-category) | Ana hesap kategorileri ve alt kategorileri | 11 |
| [`G/L Account Source Currency`](#gl-account-source-currency) | Ana hesapların kaynak para birimi ayarları ve bakiyeleri | 9 |
| [`G/L Budget Name`](#gl-budget-name) | Muhasebe bütçesi başlıkları | 7 |
| [`G/L Budget Entry`](#gl-budget-entry) | Muhasebe bütçesi kayıtları | 16 |
| [`Accounting Period`](#accounting-period) | Muhasebe dönemleri ve mali yıl başlangıçları | 7 |
| [`Dimension`](#dimension) | Boyut tanımları (departman, proje, bölge vb.) | 9 |
| [`Dimension Value`](#dimension-value) | Boyut değerleri | 14 |
| [`Dimension Set Entry`](#dimension-set-entry) | Boyut kümeleri: bir kayda bağlı bütün boyut ve değerleri | 7 |
| [`Dimension Set Tree Node`](#dimension-set-tree-node) | Boyut kümelerini bulmak için kullanılan ağaç | 4 |
| [`Default Dimension`](#default-dimension) | Kartlara (hesap, müşteri, stok vb.) bağlı varsayılan boyutlar | 13 |
| [`Default Dimension Priority`](#default-dimension-priority) | Varsayılan boyutların tablo bazında önceliği | 4 |
| [`Dimension Combination`](#dimension-combination) | Birlikte kullanılabilecek boyutlar | 3 |
| [`Dimension Value Combination`](#dimension-value-combination) | Birlikte kullanılamayan boyut değerleri | 4 |
| [`Dimension Translation`](#dimension-translation) | Boyut adlarının çevirileri | 6 |
| [`Currency`](#currency) | Para birimleri ve kur farkı hesapları | 50 |
| [`Currency Exchange Rate`](#currency-exchange-rate) | Döviz kurları | 8 |
| [`Currency Amount`](#currency-amount) | Para birimi ve tarihe göre tutarlar | 3 |
| [`Exch. Rate Adjmt. Reg.`](#exch-rate-adjmt-reg) | Kur değerleme çalıştırmalarının özeti | 17 |
| [`Exch. Rate Adjmt. Ledg. Entry`](#exch-rate-adjmt-ledg-entry) | Kur değerleme hareketlerinin ayrıntısı | 16 |
| [`Deferral Template`](#deferral-template) | Gelir ve gider erteleme şablonları | 8 |
| [`Deferral Header`](#deferral-header) | Kaydedilmemiş belgelerin erteleme planı başlığı | 16 |
| [`Deferral Line`](#deferral-line) | Kaydedilmemiş belgelerin erteleme planı satırları | 11 |
| [`Posted Deferral Header`](#posted-deferral-header) | Kaydedilmiş belgelerin erteleme planı başlığı | 18 |
| [`Posted Deferral Line`](#posted-deferral-line) | Kaydedilmiş belgelerin erteleme planı satırları | 12 |
| [`Alloc. Account Distribution`](#alloc-account-distribution) | Dağıtım hesabının pay satırları | 23 |
| [`Alloc. Acc. Manual Override`](#alloc-acc-manual-override) | Belgede elle değiştirilen dağıtım payları | 12 |
| [`Analysis View`](#analysis-view) | Boyut analizi görünümleri | 20 |
| [`Analysis View Entry`](#analysis-view-entry) | Boyut analizi için özetlenen muhasebe kayıtları | 22 |
| [`Analysis View Budget Entry`](#analysis-view-budget-entry) | Boyut analizi için özetlenen bütçe kayıtları | 11 |
| [`Analysis View Filter`](#analysis-view-filter) | Analiz görünümünün boyut süzgeçleri | 3 |
| [`Acc. Schedule Name`](#acc-schedule-name) | Mali rapor satır tanımı başlığı (eski adı: hesap planlaması) | 6 |
| [`Acc. Schedule Line`](#acc-schedule-line) | Mali rapor satır tanımının satırları | 39 |
| [`Column Layout Name`](#column-layout-name) | Mali rapor sütun tanımı başlığı | 6 |
| [`Column Layout`](#column-layout) | Mali rapor sütun tanımının sütunları | 28 |
| [`Financial Report`](#financial-report) | Mali rapor tanımları (satır ve sütun tanımlarını birleştirir) | 36 |
| [`G/L Transaction`](#gl-transaction) | Muhasebe işlemlerinin (fişlerin) özeti ve oluşan hareket sayıları | 7 |
| [`Gen. Jnl. Dim. Filter`](#gen-jnl-dim-filter) | Yinelenen günlükte boyuta göre bakiye kaydının süzgeçleri | 5 |
| [`Deferral Header Archive`](#deferral-header-archive) | Arşivlenen belgelerin erteleme planı başlığı | 15 |
| [`Deferral Line Archive`](#deferral-line-archive) | Arşivlenen belgelerin erteleme planı satırları | 11 |
| [`Curr. Exch. Rate Update Setup`](#curr-exch-rate-update-setup) | Kurları web hizmetinden alma ayarları | 8 |
| [`Dimension Correction`](#dimension-correction) | Kaydedilmiş muhasebe kayıtlarında boyut düzeltme işlemleri | 24 |
| [`Dim Correction Change`](#dim-correction-change) | Boyut düzeltmesinde değişecek boyut değerleri | 8 |
| [`Dim Correct Selection Criteria`](#dim-correct-selection-criteria) | Boyut düzeltmesinde kayıtları seçen ölçütler | 8 |
| [`Dim Correction Entry Log`](#dim-correction-entry-log) | Boyut düzeltmesinin işlediği kayıt aralıkları | 3 |
| [`Invalidated Dim Correction`](#invalidated-dim-correction) | Sonraki düzeltmenin geçersiz kıldığı boyut düzeltmeleri | 4 |
| [`Dim. Value per Account`](#dim-value-per-account) | Hesap bazında izin verilen boyut değerleri | 8 |
| [`Dimensions Template`](#dimensions-template) | Kart şablonlarına bağlı varsayılan boyutlar | 7 |
| [`Change Global Dim. Header`](#change-global-dim-header) | Genel boyut değiştirme işinin ayarları | 8 |
| [`Change Global Dim. Log Entry`](#change-global-dim-log-entry) | Genel boyut değiştirme işinin tablo bazında ilerlemesi | 19 |
| [`Date Compr. Register`](#date-compr-register) | Tarih sıkıştırma çalıştırmaları | 15 |
| [`Dimension Perspective Name`](#dimension-perspective-name) | Mali raporlar için boyut perspektifleri | 5 |
| [`Dimension Perspective Line`](#dimension-perspective-line) | Boyut perspektifinin satırları | 12 |
| [`Financial Report Category`](#financial-report-category) | Mali rapor kategorileri | 3 |
| [`Financial Report Status`](#financial-report-status) | Mali rapor durumları | 4 |
| [`Financial Report Schedule`](#financial-report-schedule) | Mali raporların zamanlanmış gönderimi | 20 |
| [`Financial Report Recipient`](#financial-report-recipient) | Zamanlanmış mali raporun alıcıları | 4 |
| [`Financial Report Export Log`](#financial-report-export-log) | Gönderilen mali raporların günlüğü | 4 |
| [`Financial Report Audit Log`](#financial-report-audit-log) | Mali raporların kim tarafından ne zaman çalıştırıldığı | 9 |
| [`Fin. Report Excel Template`](#fin-report-excel-template) | Mali raporların Excel şablonları | 5 |
| [`Financial Report Package`](#financial-report-package) | Birlikte gönderilen mali rapor paketleri | 4 |
| [`Fin. Report Package Report`](#fin-report-package-report) | Paketteki mali raporlar | 10 |
| [`Fin. Report Package Schedule`](#fin-report-package-schedule) | Mali rapor paketinin gönderim zamanlaması | 8 |
| [`Fin. Report Package Recipient`](#fin-report-package-recipient) | Mali rapor paketinin alıcıları | 5 |
| [`Acc. Sched. KPI Web Srv. Setup`](#acc-sched-kpi-web-srv-setup) | Mali göstergeleri web servisiyle yayımlama ayarları | 10 |
| [`Acc. Sched. KPI Web Srv. Line`](#acc-sched-kpi-web-srv-line) | Web servisiyle yayımlanan satır tanımları | 2 |
| [`Account Schedules Chart Setup`](#account-schedules-chart-setup) | Mali rapor grafiklerinin kullanıcı ayarları | 12 |
| [`Acc. Sched. Chart Setup Line`](#acc-sched-chart-setup-line) | Mali rapor grafiğinin ölçüleri | 10 |
| [`Spend Request`](#spend-request) | Harcama talepleri (kayıttan önce onaylanan harcamalar) | 44 |
| [`Spend Request Detail`](#spend-request-detail) | Harcama talebinin satırları | 10 |
| [`Spend Request To G/L Link`](#spend-request-to-gl-link) | Harcama talebi ile muhasebe kaydının bağı | 9 |
| [`Payroll Setup`](#payroll-setup) | Bordro içe aktarma kurulumu (tek satır) | 4 |

## G/L Account

Ana hesap kartı (hesap planı)

> Tablo numarası 15. SQL adı: Business Central'da `[ŞİRKET ADI$G_L Account$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L Account]`.

> Bakiye ve dönem hareketi FlowField'dır, `G/L Entry` tablosundan hesaplanır.

> Toplam hesaplarında (`Account Type` 2 ve 4) toplanan aralık `Totaling` alanındadır, bu hesaplarda hareket yoktur.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`; Review General Ledger Entries `$87990153-0e35-4e5d-ba61-2e93077d1699`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Ana hesap numarası (hesap kodu) | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Search Name` | Code | 100 | Arama adı | 3 |
| `Account Type` | Enum |  | Hesap türü (0 Kayıt, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 4 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 6 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 7 |
| `Account Category` | Enum |  | Hesap kategorisi (0 boş, 1 Varlıklar, 2 Yükümlülükler, 3 Özkaynaklar, 4 Gelirler, 5 Satılan malın maliyeti, 6 Giderler) | 8 |
| `Income/Balance` | Enum |  | Gelir tablosu ya da bilanço hesabı (0 Gelir tablosu, 1 Bilanço) | 9 |
| `Debit/Credit` | Option |  | İzin verilen yön: ikisi, borç veya alacak (0 İkisi, 1 Borç, 2 Alacak) | 10 |
| `No. 2` | Code | 20 | İkinci numara | 11 |
| `Comment` | Boolean |  | Yorum var mı; FlowField, SQL'de yok, kaynağı Comment Line | 12 |
| `Blocked` | Boolean |  | Bloke | 13 |
| `Direct Posting` | Boolean |  | Doğrudan kayda açık mı | 14 |
| `Reconciliation Account` | Boolean |  | Mutabakat hesabı mı | 16 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 17 |
| `No. of Blank Lines` | Integer |  | Raporda önce bırakılacak boş satır sayısı | 18 |
| `Indentation` | Integer |  | Girinti düzeyi | 19 |
| `Source Currency Code` | Code | 10 | Kaynak para birimi kodu | 20 |
| `Source Currency Posting` | Enum |  | Kaynak para biriminde kayıt kuralı (0 boş, 1 Birden çok para birimi, 2 Aynı para birimi, 3 Yalnızca yerel para birimi) | 21 |
| `Source Currency Revaluation` | Boolean |  | Kaynak para birimi değerlemesi yapılsın mı | 22 |
| `Unrealized Revaluation` | Boolean |  | Gerçekleşmemiş değerleme yapılsın mı | 23 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 25 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 26 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 28 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 29 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 30 |
| `Balance at Date` | Decimal |  | Tarih itibarıyla bakiye; FlowField, SQL'de yok, kaynağı G/L Entry | 31 |
| `Net Change` | Decimal |  | Dönem net değişimi; FlowField, SQL'de yok, kaynağı G/L Entry | 32 |
| `Budgeted Amount` | Decimal |  | Bütçelenen tutar; FlowField, SQL'de yok, kaynağı G/L Budget Entry | 33 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 34 |
| `Budget Filter` | Code | 10 | Bütçe süzgeci; FlowFilter, SQL'de yok | 35 |
| `Balance` | Decimal |  | Bakiye; FlowField, SQL'de yok, kaynağı G/L Entry | 36 |
| `Budget at Date` | Decimal |  | Tarih itibarıyla bütçe; FlowField, SQL'de yok, kaynağı G/L Budget Entry | 37 |
| `Consol. Translation Method` | Option |  | Konsolidasyonda kur çevirme yöntemi (0 Ortalama kur (elle), 1 Kapanış kuru, 2 Tarihsel kur, 3 Bileşik kur, 4 Özkaynak kuru) | 39 |
| `Consol. Debit Acc.` | Code | 20 | Konsolidasyonda borç hesabı | 40 |
| `Consol. Credit Acc.` | Code | 20 | Konsolidasyonda alacak hesabı | 41 |
| `Business Unit Filter` | Code | 20 | İş birimi süzgeci; FlowFilter, SQL'de yok | 42 |
| `Gen. Posting Type` | Enum |  | Genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 43 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 44 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 45 |
| `Picture` | Blob |  | Resim | 46 |
| `Debit Amount` | Decimal |  | Borç tutarı; FlowField, SQL'de yok, kaynağı G/L Entry | 47 |
| `Credit Amount` | Decimal |  | Alacak tutarı; FlowField, SQL'de yok, kaynağı G/L Entry | 48 |
| `Automatic Ext. Texts` | Boolean |  | Ek metinler kendiliğinden eklensin mi | 49 |
| `Budgeted Debit Amount` | Decimal |  | Bütçelenen borç tutarı; FlowField, SQL'de yok, kaynağı G/L Budget Entry | 52 |
| `Budgeted Credit Amount` | Decimal |  | Bütçelenen alacak tutarı; FlowField, SQL'de yok, kaynağı G/L Budget Entry | 53 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 54 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 55 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 56 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 57 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 58 |
| `VAT Amt.` | Decimal |  | KDV tutarı; FlowField, SQL'de yok, kaynağı G/L Entry | 59 |
| `Additional-Currency Net Change` | Decimal |  | Dönem net değişimi, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 60 |
| `Add.-Currency Balance at Date` | Decimal |  | Tarih itibarıyla bakiye, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 61 |
| `Additional-Currency Balance` | Decimal |  | Bakiye, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 62 |
| `Exchange Rate Adjustment` | Enum |  | Kur farkı düzeltme yöntemi (0 Düzeltme yok, 1 Tutarı düzelt, 2 Ek para birimi tutarını düzelt) | 63 |
| `Add.-Currency Debit Amount` | Decimal |  | Borç tutarı, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 64 |
| `Add.-Currency Credit Amount` | Decimal |  | Alacak tutarı, ek raporlama para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 65 |
| `Default IC Partner G/L Acc. No` | Code | 20 | Varsayılan şirketler arası ortak hesabı | 66 |
| `Omit Default Descr. in Jnl.` | Boolean |  | Günlükte varsayılan açıklama gelmesin | 70 |
| `Source Currency Net Change` | Decimal |  | Dönem net değişimi, kaynak para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 75 |
| `Source Curr. Balance at Date` | Decimal |  | Tarih itibarıyla bakiye, kaynak para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 76 |
| `Source Currency Balance` | Decimal |  | Bakiye, kaynak para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 77 |
| `Account Subcategory Entry No.` | Integer |  | Hesap alt kategorisinin kayıt numarası | 80 |
| `Account Subcategory Descript.` | Text | 80 | Hesap alt kategorisinin açıklaması; FlowField, SQL'de yok, kaynağı G/L Account Category | 81 |
| `VAT Reporting Date Filter` | Date |  | KDV raporlama tarihi süzgeci; FlowFilter, SQL'de yok | 82 |
| `Exclude From Consolidation` | Boolean |  | Konsolidasyon dışı | 83 |
| `Spend Request Required` | Enum |  | Harcama talebi zorunlu (0 Yok, 1 Uyarı, 2 Zorunlu) | 90 |
| `Dimension Set ID Filter` | Integer |  | Boyut kümesi numarası süzgeci; FlowFilter, SQL'de yok | 400 |
| `Cost Type No.` | Code | 20 | Maliyet türü numarası | 1100 |
| `Default Deferral Template Code` | Code | 10 | Varsayılan erteleme şablonu kodu | 1700 |
| `API Account Type` | Enum |  | API'de görünen hesap türü (0 Kayıt, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 9000 |
| `Default Sust. Account` | Code | 20 | Varsayılan sürdürülebilirlik hesabı; Sustainability eklentisi | 6210 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu; Withholding Tax eklentisi | 6785 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4850 |
| `Review Policy` | Enum |  | Kayıt inceleme kuralı; Review General Ledger Entries eklentisi | 22200 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Source Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Default IC Partner G/L Acc. No` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | No. ile eşleşir |
| `Account Subcategory Entry No.` | [`G/L Account Category`](#gl-account-category) | Entry No. ile eşleşir |
| `Cost Type No.` | [`Cost Type`](18-maliyet-nakit.md#cost-type) | No. ile eşleşir |
| `Default Deferral Template Code` | [`Deferral Template`](#deferral-template) | Deferral Code ile eşleşir |
| `Default Sust. Account` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Code ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## G/L Entry

Muhasebe kayıtları (yevmiye satırları, defter-i kebir hareketleri)

> Tablo numarası 17. SQL adı: Business Central'da `[ŞİRKET ADI$G_L Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L Entry]`.

> `Amount` yerel para birimindedir; borç artı, alacak eksidir. `Debit Amount` ve `Credit Amount` de saklanır.

> Yıl sonu kapanış kayıtları kapanış tarihiyle durur: SQL'de tarihin saat kısmı 23:59:59'dur.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Review General Ledger Entries `$87990153-0e35-4e5d-ba61-2e93077d1699`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Description` | Text | 100 | Açıklama | 7 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 10 |
| `Amount` | Decimal |  | Tutar | 17 |
| `Source Currency Amount` | Decimal |  | Kaynak para biriminde tutar | 18 |
| `Source Currency VAT Amount` | Decimal |  | Kaynak para biriminde KDV tutarı | 19 |
| `Source Currency Code` | Code | 10 | Kaynak para birimi kodu | 20 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 23 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 24 |
| `User ID` | Code | 50 | Kullanıcı | 27 |
| `Source Code` | Code | 10 | Kaynak kodu | 28 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 29 |
| `Prior-Year Entry` | Boolean |  | Kapanmış yıla yapılan kayıt | 30 |
| `Job No.` | Code | 20 | Proje numarası | 41 |
| `Quantity` | Decimal |  | Miktar | 42 |
| `VAT Amount` | Decimal |  | KDV tutarı | 43 |
| `Business Unit Code` | Code | 20 | İş birimi kodu | 45 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 46 |
| `Reason Code` | Code | 10 | Neden kodu | 47 |
| `Gen. Posting Type` | Enum |  | Genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 48 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 49 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 50 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 51 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 52 |
| `Debit Amount` | Decimal |  | Borç tutarı | 53 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 54 |
| `Document Date` | Date |  | Belge tarihi | 55 |
| `External Document No.` | Code | 35 | Dış belge numarası | 56 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan) | 57 |
| `Source No.` | Code | 20 | Kaynak numarası | 58 |
| `No. Series` | Code | 20 | Numara serisi | 59 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 60 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 61 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 62 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 63 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 64 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 65 |
| `Additional-Currency Amount` | Decimal |  | Tutar, ek raporlama para biriminde | 68 |
| `Add.-Currency Debit Amount` | Decimal |  | Borç tutarı, ek raporlama para biriminde | 69 |
| `Add.-Currency Credit Amount` | Decimal |  | Alacak tutarı, ek raporlama para biriminde | 70 |
| `Close Income Statement Dim. ID` | Integer |  | Gelir tablosu kapanışının boyut numarası | 71 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 72 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 73 |
| `Reversed by Entry No.` | Integer |  | Bu kaydı ters çeviren kayıt numarası | 74 |
| `Reversed Entry No.` | Integer |  | Ters çevrilen kayıt numarası | 75 |
| `G/L Account Name` | Text | 100 | Ana hesap adı; FlowField, SQL'de yok, kaynağı G/L Account | 76 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 78 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 79 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 95 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 481 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 482 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 483 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 484 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 485 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu; FlowField, SQL'de yok, kaynağı Dimension Set Entry | 486 |
| `Last Dim. Correction Entry No.` | Integer |  | Son boyut düzeltmesinin kayıt numarası | 495 |
| `Last Dim. Correction Node` | Integer |  | Son boyut düzeltmesinin düğümü | 496 |
| `Dimension Changes Count` | Integer |  | Boyut değişikliği sayısı | 497 |
| `Allocation Account No.` | Code | 20 | Dağıtım hesabı numarası | 2678 |
| `Alloc. Journal Line SystemId` | Guid |  | Dağıtılan günlük satırının SystemId değeri | 2679 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5400 |
| `FA Entry Type` | Option |  | Duran varlık hareketinin türü (0 boş, 1 Duran varlık, 2 Bakım) | 5600 |
| `FA Entry No.` | Integer |  | Duran varlık hareket numarası | 5601 |
| `Comment` | Text | 250 | Yorum | 5618 |
| `Non-Deductible VAT Amount` | Decimal |  | İndirilemeyen KDV tutarı | 6200 |
| `Non-Deductible VAT Amount ACY` | Decimal |  | İndirilemeyen KDV tutarı, ek raporlama para biriminde | 6201 |
| `Src. Curr. Non-Ded. VAT Amount` | Decimal |  | İndirilemeyen KDV tutarı, kaynak para biriminde | 6202 |
| `Account Id` | Guid |  | Hesap kaydının SystemId değeri; FlowField, SQL'de yok, kaynağı G/L Account | 8001 |
| `Last Modified DateTime` | DateTime |  | Son değişiklik tarihi ve saati | 8005 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası; Subscription Billing eklentisi | 8000 |
| `Reviewed` | Boolean |  | İncelendi; FlowField, SQL'de yok, kaynağı G/L Entry Review Log; Review General Ledger Entries eklentisi | 22212 |
| `Reviewed By` | Code | 50 | İnceleyen kullanıcı; FlowField, SQL'de yok, kaynağı G/L Entry Review Log; Review General Ledger Entries eklentisi | 22213 |
| `Reviewed Date` | DateTime |  | İnceleme tarihi; FlowField, SQL'de yok, kaynağı G/L Entry Review Log; Review General Ledger Entries eklentisi | 22214 |
| `Reviewed Identifier` | Integer |  | İnceleme numarası; FlowField, SQL'de yok, kaynağı G/L Entry Review Log; Review General Ledger Entries eklentisi | 22215 |
| `Reviewed Amount` | Decimal |  | İncelenen tutar; FlowField, SQL'de yok, kaynağı G/L Entry Review Log; Review General Ledger Entries eklentisi | 22217 |
| `Amount to Review` | Decimal |  | İncelenecek tutar; Review General Ledger Entries eklentisi | 22218 |
| `Review Policy` | Enum |  | Kayıt inceleme kuralı; FlowField, SQL'de yok, kaynağı G/L Account; Review General Ledger Entries eklentisi | 22219 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Bal. Account Type = IC Partner iken |
| `Bal. Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Bal. Account Type = Employee iken |
| `Source Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Transaction No.` | [`G/L Transaction`](#gl-transaction) | No. ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Source Type = Bank Account iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Asset iken |
| `Source No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Source Type = Employee iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Reversed by Entry No.` | [`G/L Entry`](#gl-entry) | Entry No. ile eşleşir |
| `Reversed Entry No.` | [`G/L Entry`](#gl-entry) | Entry No. ile eşleşir |
| `G/L Register No.` | [`G/L Register`](#gl-register) | No. ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `FA Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Entry No. ile eşleşir; FA Entry Type = Fixed Asset iken |
| `FA Entry No.` | [`Maintenance Ledger Entry`](13-duran-varlik.md#maintenance-ledger-entry) | Entry No. ile eşleşir; FA Entry Type = Maintenance iken |
| `Subscription Contract No.` | [`Customer Subscription Contract`](25-abonelik.md#customer-subscription-contract) | No. ile eşleşir; Source Type = Customer iken |
| `Subscription Contract No.` | [`Vendor Subscription Contract`](25-abonelik.md#vendor-subscription-contract) | No. ile eşleşir; Source Type = Vendor iken |

## G/L Register

Muhasebe kayıt defteri: her kayıt işleminin ilk ve son numaraları

> Tablo numarası 45. SQL adı: Business Central'da `[ŞİRKET ADI$G_L Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L Register]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `From Entry No.` | Integer |  | İlk kayıt numarası | 2 |
| `To Entry No.` | Integer |  | Son kayıt numarası | 3 |
| `Creation Date` | Date |  | Oluşturma tarihi | 4 |
| `Source Code` | Code | 10 | Kaynak kodu | 5 |
| `User ID` | Code | 50 | Kullanıcı | 6 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 7 |
| `From VAT Entry No.` | Integer |  | İlk KDV hareketi numarası | 8 |
| `To VAT Entry No.` | Integer |  | Son KDV hareketi numarası | 9 |
| `Reversed` | Boolean |  | Ters kaydı yapıldı | 10 |
| `Creation Time` | Time |  | Oluşturma saati | 11 |
| `Journal Templ. Name` | Code | 10 | Günlük şablonu adı | 12 |
| `No. of Transactions` | Integer |  | İşlem sayısı; FlowField, SQL'de yok, kaynağı G/L Transaction | 13 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 10700 |
| `From Withholding Tax Entry No.` | Integer |  | İlk stopaj hareketi numarası; Withholding Tax eklentisi | 6784 |
| `To Withholding Tax Entry No.` | Integer |  | Son stopaj hareketi numarası; Withholding Tax eklentisi | 6785 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `From Entry No.` | [`G/L Entry`](#gl-entry) | Entry No. ile eşleşir |
| `To Entry No.` | [`G/L Entry`](#gl-entry) | Entry No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `From VAT Entry No.` | [`VAT Entry`](17-kdv-vergi.md#vat-entry) | Entry No. ile eşleşir |
| `To VAT Entry No.` | [`VAT Entry`](17-kdv-vergi.md#vat-entry) | Entry No. ile eşleşir |
| `From Withholding Tax Entry No.` | [`Withholding Tax Entry`](29-diger-eklentiler.md#withholding-tax-entry) | Entry No. ile eşleşir |
| `To Withholding Tax Entry No.` | [`Withholding Tax Entry`](29-diger-eklentiler.md#withholding-tax-entry) | Entry No. ile eşleşir |

## Gen. Journal Line

Henüz kaydedilmemiş genel günlük satırları (fiş, tahsilat, ödeme, virman)

> Tablo numarası 81. SQL adı: Business Central'da `[ŞİRKET ADI$Gen_ Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Gen_ Journal Line]`.

> Bu tablodaki satırlar henüz kaydedilmemiştir; muhasebe kaydı `G/L Entry` tablosundadır.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: E-Document Core `$e1d97edc-c239-46b4-8d84-6368bdf67c8b`; Shopify Connector `$ec255f57-31d0-4ca2-b751-f2fa7c745abb`; Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Account Type` | Enum |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 3 |
| `Account No.` | Code | 20 | Hesap numarası | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 6 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `VAT %` | Decimal |  | KDV oranı (%) | 10 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 11 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 12 |
| `Amount` | Decimal |  | Tutar | 13 |
| `Debit Amount` | Decimal |  | Borç tutarı | 14 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 15 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 16 |
| `Balance (LCY)` | Decimal |  | Bakiye, yerel para biriminde | 17 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 18 |
| `Sales/Purch. (LCY)` | Decimal |  | KDV hariç satış veya alış tutarı, yerel para biriminde | 19 |
| `Profit (LCY)` | Decimal |  | Kâr, yerel para biriminde | 20 |
| `Inv. Discount (LCY)` | Decimal |  | Fatura iskontosu, yerel para biriminde | 21 |
| `Bill-to/Pay-to No.` | Code | 20 | Fatura kesilen müşteri veya ödeme yapılacak satıcı numarası | 22 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 23 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 24 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 25 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 26 |
| `Pending Approval` | Boolean |  | Onay bekliyor | 28 |
| `Source Code` | Code | 10 | Kaynak kodu | 29 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 30 |
| `Your Reference` | Text | 35 | Karşı tarafın referansı | 31 |
| `On Hold` | Code | 3 | Beklemede işareti | 34 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 35 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 36 |
| `Due Date` | Date |  | Vade tarihi | 38 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 39 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 40 |
| `Job No.` | Code | 20 | Proje numarası | 42 |
| `Quantity` | Decimal |  | Miktar | 43 |
| `VAT Amount` | Decimal |  | KDV tutarı | 44 |
| `VAT Posting` | Option |  | KDV kaydı elle mi, otomatik mi (0 Otomatik KDV kaydı, 1 Elle KDV kaydı) | 45 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 47 |
| `Applies-to ID` | Code | 50 | Kapama işareti (aynı değeri taşıyan kayıtlar birlikte kapatılır) | 48 |
| `Business Unit Code` | Code | 20 | İş birimi kodu | 50 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 51 |
| `Reason Code` | Code | 10 | Neden kodu | 52 |
| `Recurring Method` | Enum |  | Yineleme yöntemi (0 boş, 1 F Sabit, 2 V Değişken, 3 B Bakiye, 4 RF Ters kayıtlı sabit, 5 RV Ters kayıtlı değişken, 6 RB Ters kayıtlı bakiye, 7 BD Boyuta göre bakiye, 8 RBD Boyuta göre ters kayıtlı bakiye) | 53 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 54 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 55 |
| `Allocated Amt. (LCY)` | Decimal |  | Dağıtılan tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Gen. Jnl. Allocation | 56 |
| `Gen. Posting Type` | Enum |  | Genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 57 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 58 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 59 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 60 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 61 |
| `Allow Application` | Boolean |  | Kapamaya izin ver | 62 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 63 |
| `Bal. Gen. Posting Type` | Enum |  | Karşı hesap: genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 64 |
| `Bal. Gen. Bus. Posting Group` | Code | 20 | Karşı hesap: genel iş muhasebe grubu | 65 |
| `Bal. Gen. Prod. Posting Group` | Code | 20 | Karşı hesap: genel ürün muhasebe grubu | 66 |
| `Bal. VAT Calculation Type` | Enum |  | Karşı hesap: KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 67 |
| `Bal. VAT %` | Decimal |  | Karşı hesap: KDV oranı (%) | 68 |
| `Bal. VAT Amount` | Decimal |  | Karşı hesap: KDV tutarı | 69 |
| `Bank Payment Type` | Enum |  | Banka ödeme türü (0 boş, 1 Bilgisayar çeki, 2 El çeki, 3 Elektronik ödeme, 4 Elektronik ödeme (IAT)) | 70 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 71 |
| `Bal. VAT Base Amount` | Decimal |  | Karşı hesap: KDV matrahı | 72 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 73 |
| `Print Posted Documents` | Boolean |  | Kaydedilen belgeleri yazdır | 74 |
| `Check Printed` | Boolean |  | Çek yazdırıldı | 75 |
| `Document Date` | Date |  | Belge tarihi | 76 |
| `External Document No.` | Code | 35 | Dış belge numarası | 77 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan) | 78 |
| `Source No.` | Code | 20 | Kaynak numarası | 79 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 80 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 82 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 83 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 84 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 85 |
| `Bal. Tax Area Code` | Code | 20 | Karşı hesap: satış vergisi bölgesi kodu | 86 |
| `Bal. Tax Liable` | Boolean |  | Karşı hesap: satış vergisine tabi mi | 87 |
| `Bal. Tax Group Code` | Code | 20 | Karşı hesap: satış vergisi grubu kodu | 88 |
| `Bal. Use Tax` | Boolean |  | Karşı hesap: kullanım vergisi | 89 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 90 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 91 |
| `Bal. VAT Bus. Posting Group` | Code | 20 | Karşı hesap: KDV iş muhasebe grubu | 92 |
| `Bal. VAT Prod. Posting Group` | Code | 20 | Karşı hesap: KDV ürün muhasebe grubu | 93 |
| `Additional-Currency Posting` | Option |  | Ek raporlama para birimi kaydı (0 Yok, 1 Yalnızca tutar, 2 Yalnızca ek para birimi tutarı) | 95 |
| `FA Add.-Currency Factor` | Decimal |  | Duran varlık için ek para birimi çarpanı | 98 |
| `Source Currency Code` | Code | 10 | Kaynak para birimi kodu | 99 |
| `Source Currency Amount` | Decimal |  | Kaynak para biriminde tutar | 100 |
| `Source Curr. VAT Base Amount` | Decimal |  | KDV matrahı, kaynak para biriminde | 101 |
| `Source Curr. VAT Amount` | Decimal |  | KDV tutarı, kaynak para biriminde | 102 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 103 |
| `VAT Amount (LCY)` | Decimal |  | KDV tutarı, yerel para biriminde | 104 |
| `VAT Base Amount (LCY)` | Decimal |  | KDV matrahı, yerel para biriminde | 105 |
| `Bal. VAT Amount (LCY)` | Decimal |  | Karşı hesap: KDV tutarı, yerel para biriminde | 106 |
| `Bal. VAT Base Amount (LCY)` | Decimal |  | Karşı hesap: KDV matrahı, yerel para biriminde | 107 |
| `Reversing Entry` | Boolean |  | Ters kayıt satırı | 108 |
| `Allow Zero-Amount Posting` | Boolean |  | Sıfır tutarlı kayda izin ver | 109 |
| `Ship-to/Order Address Code` | Code | 10 | Sevk veya sipariş adresi kodu | 110 |
| `VAT Difference` | Decimal |  | KDV farkı | 111 |
| `Bal. VAT Difference` | Decimal |  | Karşı hesap: KDV farkı | 112 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 113 |
| `IC Direction` | Enum |  | Şirketler arası yön (0 Giden, 1 Gelen) | 114 |
| `IC Partner Transaction No.` | Integer |  | Şirketler arası ortağın işlem numarası | 117 |
| `Sell-to/Buy-from No.` | Code | 20 | Müşteri veya satıcı numarası | 118 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 119 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 120 |
| `Prepayment` | Boolean |  | Ön ödeme (avans) | 121 |
| `Financial Void` | Boolean |  | Çekin mali iptali | 122 |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | KDV ayarı günlük satırlarına kopyalansın | 123 |
| `VAT Base Before Pmt. Disc.` | Decimal |  | Peşin iskontosundan önceki KDV matrahı | 125 |
| `Orig. Pmt. Disc. Possible` | Decimal |  | İlk kullanılabilir peşin iskontosu | 126 |
| `Orig. Pmt. Disc. Possible(LCY)` | Decimal |  | İlk kullanılabilir peşin iskontosu, yerel para biriminde | 127 |
| `VAT Reporting Date` | Date |  | KDV raporlama tarihi | 128 |
| `Zero Src. Curr. Amount` | Boolean |  | Kaynak para birimi tutarı sıfır | 129 |
| `IC Account Type` | Enum |  | Şirketler arası hesap türü (0 Ana hesap, 1 Banka hesabı) | 130 |
| `IC Account No.` | Code | 20 | Şirketler arası hesap numarası | 131 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 146 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 147 |
| `Job Queue Status` | Enum |  | İş kuyruğu durumu (0 boş, 1 Kayıt için sırada, 2 Hata, 3 Kayıt) | 160 |
| `Job Queue Entry ID` | Guid |  | İş kuyruğu kaydı | 161 |
| `Incoming Document Entry No.` | Integer |  | Gelen belge kayıt numarası | 165 |
| `Creditor No.` | Code | 20 | Alacaklı numarası | 170 |
| `Payment Reference` | Code | 50 | Ödeme referansı | 171 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 172 |
| `Applies-to Ext. Doc. No.` | Code | 35 | Kapatılacak dış belge numarası | 173 |
| `Invoice Received Date` | Date |  | Faturanın alındığı tarih | 175 |
| `Keep Description` | Boolean |  | Açıklamayı koru | 180 |
| `Recipient Bank Account` | Code | 20 | Alıcının banka hesabı | 288 |
| `Message to Recipient` | Text | 140 | Alıcıya mesaj | 289 |
| `Exported to Payment File` | Boolean |  | Ödeme dosyasına aktarıldı | 290 |
| `Has Payment Export Error` | Boolean |  | Ödeme dosyası hatası var; FlowField, SQL'de yok, kaynağı Payment Jnl. Export Error Text | 291 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Remit-to Code` | Code | 20 | Ödeme adresi: kod | 1000 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Unit Price (LCY)` | Decimal |  | Proje birim fiyatı, yerel para biriminde | 1002 |
| `Job Total Price (LCY)` | Decimal |  | Proje toplam fiyatı, yerel para biriminde | 1003 |
| `Job Quantity` | Decimal |  | Proje miktarı | 1004 |
| `Job Unit Cost (LCY)` | Decimal |  | Proje birim maliyeti, yerel para biriminde | 1005 |
| `Job Line Discount %` | Decimal |  | Proje satır iskontosu (%) | 1006 |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Proje satır iskontosu tutarı, yerel para biriminde | 1007 |
| `Job Unit Of Measure Code` | Code | 10 | Proje ölçü birimi kodu | 1008 |
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 1009 |
| `Job Unit Price` | Decimal |  | Proje birim fiyatı | 1010 |
| `Job Total Price` | Decimal |  | Proje toplam fiyatı | 1011 |
| `Job Unit Cost` | Decimal |  | Proje birim maliyeti | 1012 |
| `Job Total Cost` | Decimal |  | Proje toplam maliyeti | 1013 |
| `Job Line Discount Amount` | Decimal |  | Proje satır iskontosu tutarı | 1014 |
| `Job Line Amount` | Decimal |  | Proje satır tutarı | 1015 |
| `Job Total Cost (LCY)` | Decimal |  | Proje toplam maliyeti, yerel para biriminde | 1016 |
| `Job Line Amount (LCY)` | Decimal |  | Proje satır tutarı, yerel para biriminde | 1017 |
| `Job Currency Factor` | Decimal |  | Proje kur çarpanı | 1018 |
| `Job Currency Code` | Code | 10 | Proje para birimi kodu | 1019 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1020 |
| `Job Remaining Qty.` | Decimal |  | Projede kalan miktar | 1030 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `Data Exch. Entry No.` | Integer |  | Veri alışverişi kayıt numarası | 1220 |
| `Payer Information` | Text | 50 | Ödeyen bilgisi | 1221 |
| `Transaction Information` | Text | 100 | İşlem bilgisi | 1222 |
| `Data Exch. Line No.` | Integer |  | Veri alışverişi satır numarası | 1223 |
| `Applied Automatically` | Boolean |  | Kendiliğinden kapatıldı | 1224 |
| `Linked Table ID` | Integer |  | Bağlı tablo numarası | 1300 |
| `Linked System ID` | Guid |  | Bağlı kaydın SystemId değeri | 1301 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Deferral Line No.` | Integer |  | Erteleme satır numarası | 1701 |
| `Selected Alloc. Account No.` | Code | 20 | Seçilen dağıtım hesabı | 2676 |
| `Alloc. Acc. Modified by User` | Boolean |  | Dağıtım kullanıcı tarafından değiştirildi; FlowField, SQL'de yok, kaynağı Microsoft | 2677 |
| `Allocation Account No.` | Code | 20 | Dağıtım hesabı numarası | 2678 |
| `Alloc. Journal Line SystemId` | Guid |  | Dağıtılan günlük satırının SystemId değeri | 2679 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5400 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 boş, 1 Edinme maliyeti, 2 Amortisman, 3 Değer düşüklüğü, 4 Değer artışı, 5 Özel 1, 6 Özel 2, 7 Elden çıkarma, 8 Bakım, 11 Ek amortisman, 13 İstisnai amortisman) | 5601 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Salvage Value` | Decimal |  | Hurda değeri | 5603 |
| `No. of Depreciation Days` | Integer |  | Amortisman gün sayısı | 5604 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Depr. Acquisition Cost` | Boolean |  | Edinme maliyetine amortisman ayır | 5606 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 5609 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 5610 |
| `Budgeted FA No.` | Code | 20 | Bütçelenen duran varlık numarası | 5611 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `FA Reclassification Entry` | Boolean |  | Yeniden sınıflama kaydı | 5614 |
| `FA Error Entry No.` | Integer |  | Hatalı duran varlık kaydının numarası | 5615 |
| `Index Entry` | Boolean |  | Endeksleme kaydı | 5616 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 5617 |
| `Comment` | Text | 250 | Yorum | 5618 |
| `Check Exported` | Boolean |  | Çek dışa aktarıldı | 5701 |
| `Check Transmitted` | Boolean |  | Çek iletildi | 5702 |
| `Reverse Date Calculation` | DateFormula |  | Tarihi ters hesapla | 5703 |
| `Non-Deductible VAT %` | Decimal |  | İndirilemeyen KDV oranı (%) | 6200 |
| `Non-Deductible VAT Base` | Decimal |  | İndirilemeyen KDV matrahı | 6201 |
| `Non-Deductible VAT Amount` | Decimal |  | İndirilemeyen KDV tutarı | 6202 |
| `Non-Deductible VAT Base LCY` | Decimal |  | İndirilemeyen KDV matrahı, yerel para biriminde | 6203 |
| `Non-Deductible VAT Amount LCY` | Decimal |  | İndirilemeyen KDV tutarı, yerel para biriminde | 6204 |
| `Non-Deductible VAT Base ACY` | Decimal |  | İndirilemeyen KDV matrahı, ek raporlama para biriminde | 6205 |
| `Non-Deductible VAT Amount ACY` | Decimal |  | İndirilemeyen KDV tutarı, ek raporlama para biriminde | 6206 |
| `FA G/L Account No.` | Code | 20 | Duran varlığın ana hesap numarası | 6207 |
| `Non-Deductible VAT Diff.` | Decimal |  | İndirilemeyen KDV farkı | 6208 |
| `Bal. Non-Ded. VAT %` | Decimal |  | Karşı hesap: indirilemeyen KDV oranı (%) | 6209 |
| `Bal. Non-Ded. VAT Base` | Decimal |  | Karşı hesap: indirilemeyen KDV matrahı | 6210 |
| `Bal. Non-Ded. VAT Amount` | Decimal |  | Karşı hesap: indirilemeyen KDV tutarı | 6211 |
| `Bal. Non-Ded. VAT Base LCY` | Decimal |  | Karşı hesap: indirilemeyen KDV matrahı, yerel para biriminde | 6212 |
| `Bal. Non-Ded. VAT Amount LCY` | Decimal |  | Karşı hesap: indirilemeyen KDV tutarı, yerel para biriminde | 6213 |
| `Non-Ded. VAT FA Cost` | Boolean |  | Duran varlık maliyetine eklenen indirilemeyen KDV | 6230 |
| `Account Id` | Guid |  | Hesap kaydının SystemId değeri | 8001 |
| `Customer Id` | Guid |  | Müşteri kaydının SystemId değeri | 8002 |
| `Applies-to Invoice Id` | Guid |  | Kapatılacak faturanın SystemId değeri | 8003 |
| `Contact Graph Id` | Text | 250 | İlgili kişinin Microsoft Graph kimliği | 8004 |
| `Last Modified DateTime` | DateTime |  | Son değişiklik tarihi ve saati | 8005 |
| `Journal Batch Id` | Guid |  | Günlük grubu kaydının SystemId değeri | 8006 |
| `Payment Method Id` | Guid |  | Ödeme yöntemi kaydının SystemId değeri | 8007 |
| `Balance Account Id` | Guid |  | Karşı hesap kaydının SystemId değeri | 8008 |
| `Vendor Id` | Guid |  | Satıcı kaydının SystemId değeri | 8009 |
| `Remit. Advice E-Doc. Created` | Boolean |  | Ödeme bildirimi e-belgesi oluşturuldu; E-Document Core eklentisi | 6100 |
| `Shpfy Transaction Id` | BigInteger |  | Shopify ödeme işlemi kimliği; Shopify Connector eklentisi | 30100 |
| `Subscription Contract No.` | Code | 20 | Abonelik sözleşmesi numarası; Subscription Billing eklentisi | 8051 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6214 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6215 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6216 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6217 |
| `Total Emission CO2` | Decimal |  | Toplam CO2 emisyonu; Sustainability eklentisi | 6218 |
| `Total Emission CH4` | Decimal |  | Toplam CH4 emisyonu; Sustainability eklentisi | 6219 |
| `Total Emission N2O` | Decimal |  | Toplam N2O emisyonu; Sustainability eklentisi | 6220 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6221 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6222 |
| `Expense User No.` | Code | 20 | Masrafı yapan kullanıcı numarası; Expense Agent eklentisi | 6500 |
| `Expense Category` | Code | 20 | Masraf kategorisi; Expense Agent eklentisi | 6501 |
| `Expense Subcategory Code` | Code | 20 | Masraf alt kategorisi kodu; Expense Agent eklentisi | 6502 |
| `EA Corp Card Trans Entry No.` | Integer |  | Kart işleminin kayıt numarası; Expense Agent eklentisi | 7420 |
| `EA Corp Card Settle Entry No.` | Integer |  | Kart borcu ödemesinin kayıt numarası; Expense Agent eklentisi | 7421 |
| `Wthldg. Tax Bus. Post. Group` | Code | 20 | Stopaj iş muhasebe grubu; Withholding Tax eklentisi | 6784 |
| `Wthldg. Tax Prod. Post. Group` | Code | 20 | Stopaj ürün muhasebe grubu; Withholding Tax eklentisi | 6785 |
| `Withholding Tax Entry No.` | Integer |  | Stopaj hareketi numarası; Withholding Tax eklentisi | 6787 |
| `Wthldg. Tax Report Line No.` | Code | 20 | Stopaj raporu satır numarası; Withholding Tax eklentisi | 6788 |
| `Skip Withholding Tax` | Boolean |  | Stopaj hesaplama; Withholding Tax eklentisi | 6789 |
| `WHT Certificate Printed` | Boolean |  | Stopaj belgesi yazdırıldı; Withholding Tax eklentisi | 6790 |
| `Withholding Tax Payment` | Boolean |  | Stopaj ödemesi; Withholding Tax eklentisi | 6791 |
| `Is Withholding Tax` | Boolean |  | Stopaj satırı mı; Withholding Tax eklentisi | 6792 |
| `WHT Interest Amount` | Decimal |  | Faiz tutarı (stopajlı ödeme); Withholding Tax eklentisi | 6793 |
| `WHT Interest Amount (LCY)` | Decimal |  | Faiz tutarı (stopajlı ödeme), yerel para biriminde; Withholding Tax eklentisi | 6794 |
| `WHT Actual Vendor No.` | Code | 20 | Stopajın gerçek satıcı numarası; Withholding Tax eklentisi | 6803 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4852 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Account Type = Fixed Asset iken |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Account Type = Employee iken |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Bal. Account Type = IC Partner iken |
| `Bal. Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Bal. Account Type = Employee iken |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir; Account Type = Customer iken |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir; Account Type = Vendor iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Account Type = Fixed Asset iken |
| `Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Code ile eşleşir; Account Type = Employee iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |
| `Journal Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Bal. Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Bal. Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Source Type = Bank Account iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Asset iken |
| `Source No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Source Type = Employee iken |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `Bal. Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Bal. Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Bal. VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Bal. VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Source Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Bill-to/Pay-to No.; Account Type = Customer iken |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Bill-to/Pay-to No.; Account Type = Vendor iken |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Sell-to/Buy-from No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Sell-to/Buy-from No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Account No.` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | No. ile eşleşir; IC Account Type = G/L Account iken |
| `IC Account No.` | [`IC Bank Account`](19-sirketler-arasi.md#ic-bank-account) | anahtarla eşleşir; IC Partner Code = IC Partner Code; Account Type = Customer iken; IC Account Type = Bank Account iken |
| `Spend Request No.` | [`Spend Request`](#spend-request) | No. ile eşleşir |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Entry No. ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Recipient Bank Account` | [`Customer Bank Account`](02-musteri.md#customer-bank-account) | Code ile eşleşir; Customer No. = Account No.; Account Type = Customer iken |
| `Recipient Bank Account` | [`Vendor Bank Account`](03-satici.md#vendor-bank-account) | Code ile eşleşir; Vendor No. = Account No.; Account Type = Vendor iken |
| `Recipient Bank Account` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Employee No. Filter = Account No.; Account Type = Employee iken |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Remit-to Code` | [`Remit Address`](03-satici.md#remit-address) | Code ile eşleşir; Vendor No. = Sell-to/Buy-from No. |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Job Unit Of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Account No.; Account Type = Customer iken |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Entry No. ile eşleşir |
| `Deferral Code` | [`Deferral Template`](#deferral-template) | Deferral Code ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Code ile eşleşir |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | No. ile eşleşir |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `FA Error Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Entry No. ile eşleşir |
| `Account Id` | [`G/L Account`](#gl-account) | SystemId ile eşleşir |
| `Customer Id` | [`Customer`](02-musteri.md#customer) | SystemId ile eşleşir |
| `Journal Batch Id` | [`Gen. Journal Batch`](#gen-journal-batch) | SystemId ile eşleşir |
| `Payment Method Id` | [`Payment Method`](04-banka-odeme.md#payment-method) | SystemId ile eşleşir |
| `Balance Account Id` | [`G/L Account`](#gl-account) | SystemId ile eşleşir |
| `Vendor Id` | [`Vendor`](03-satici.md#vendor) | SystemId ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Expense User No.` | [`Expense User`](28-masraf.md#expense-user) | No. ile eşleşir |
| `Expense Category` | [`Expense Category`](28-masraf.md#expense-category) | Code ile eşleşir |
| `EA Corp Card Trans Entry No.` | [`EA Corp Card Trans`](28-masraf.md#ea-corp-card-trans) | Entry No. ile eşleşir |
| `EA Corp Card Settle Entry No.` | [`EA Corp Card Settlement`](28-masraf.md#ea-corp-card-settlement) | Settlement Entry No. ile eşleşir |
| `Wthldg. Tax Bus. Post. Group` | [`Wthldg. Tax Bus. Post. Group`](29-diger-eklentiler.md#wthldg-tax-bus-post-group) | Code ile eşleşir |
| `Wthldg. Tax Prod. Post. Group` | [`Wthldg. Tax Prod. Post. Group`](29-diger-eklentiler.md#wthldg-tax-prod-post-group) | Code ile eşleşir |
| `WHT Actual Vendor No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Gen. Journal Batch

Genel günlük grupları

> Tablo numarası 232. SQL adı: Business Central'da `[ŞİRKET ADI$Gen_ Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Gen_ Journal Batch]`.

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Reason Code` | Code | 10 | Neden kodu | 4 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 5 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 6 |
| `No. Series` | Code | 20 | Numara serisi | 7 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 8 |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | KDV ayarı günlük satırlarına kopyalansın | 9 |
| `Allow VAT Difference` | Boolean |  | KDV farkına izin ver | 10 |
| `Allow Payment Export` | Boolean |  | Ödeme dosyası üretimine izin ver | 11 |
| `Bank Statement Import Format` | Code | 20 | Banka ekstresi içe aktarma biçimi | 12 |
| `Template Type` | Enum |  | Şablon türü (0 Genel, 1 Satış, 2 Alış, 3 Tahsilat, 4 Ödeme, 5 Varlıklar, 6 Şirketler arası, 7 Projeler, 15 Banka yatırma); FlowField, SQL'de yok, kaynağı Gen. Journal Template | 21 |
| `Recurring` | Boolean |  | Yinelenen; FlowField, SQL'de yok, kaynağı Gen. Journal Template | 22 |
| `Suggest Balancing Amount` | Boolean |  | Karşı tutarı öner | 23 |
| `Pending Approval` | Boolean |  | Onay bekliyor | 28 |
| `Copy to Posted Jnl. Lines` | Boolean |  | Satırları kaydedilmiş günlüğe kopyala | 31 |
| `No. of Lines` | Integer |  | Satır sayısı; FlowField, SQL'de yok, kaynağı Gen. Journal Line | 40 |
| `Last Modified DateTime` | DateTime |  | Son değişiklik tarihi ve saati | 8001 |
| `BalAccountId` | Guid |  | Karşı hesap kaydının SystemId değeri | 8002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Bal. Account Type = IC Partner iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Bank Statement Import Format` | [`Bank Export/Import Setup`](04-banka-odeme.md#bank-exportimport-setup) | Code ile eşleşir |

## Gen. Journal Template

Genel günlük şablonları

> Tablo numarası 80. SQL adı: Business Central'da `[ŞİRKET ADI$Gen_ Journal Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Gen_ Journal Template]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Test Report ID` | Integer |  | Deneme raporu numarası | 5 |
| `Page ID` | Integer |  | Sayfa numarası | 6 |
| `Posting Report ID` | Integer |  | Kayıt raporu numarası | 7 |
| `Force Posting Report` | Boolean |  | Kayıt raporunu zorunlu yazdır | 8 |
| `Type` | Enum |  | Tür (0 Genel, 1 Satış, 2 Alış, 3 Tahsilat, 4 Ödeme, 5 Varlıklar, 6 Şirketler arası, 7 Projeler, 15 Banka yatırma) | 9 |
| `Source Code` | Code | 10 | Kaynak kodu | 10 |
| `Reason Code` | Code | 10 | Neden kodu | 11 |
| `Recurring` | Boolean |  | Yinelenen | 12 |
| `Test Report Caption` | Text | 250 | Deneme raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 15 |
| `Page Caption` | Text | 250 | Sayfa adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 16 |
| `Posting Report Caption` | Text | 250 | Kayıt raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 17 |
| `Force Doc. Balance` | Boolean |  | Belge bazında denklik zorunlu | 18 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 19 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 20 |
| `No. Series` | Code | 20 | Numara serisi | 21 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 22 |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | KDV ayarı günlük satırlarına kopyalansın | 23 |
| `Allow VAT Difference` | Boolean |  | KDV farkına izin ver | 24 |
| `Cust. Receipt Report ID` | Integer |  | Müşteri makbuzu raporu | 25 |
| `Cust. Receipt Report Caption` | Text | 250 | Müşteri makbuzu raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 26 |
| `Vendor Receipt Report ID` | Integer |  | Satıcı makbuzu raporu | 27 |
| `Vendor Receipt Report Caption` | Text | 250 | Satıcı makbuzu raporu adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 28 |
| `Increment Batch Name` | Boolean |  | Grup adını artır | 30 |
| `Copy to Posted Jnl. Lines` | Boolean |  | Satırları kaydedilmiş günlüğe kopyala | 31 |
| `Allow Posting Date From` | Date |  | Kayda izin verilen ilk tarih | 32 |
| `Allow Posting Date To` | Date |  | Kayda izin verilen son tarih | 33 |
| `Unlink Inc. Doc On Posting` | Boolean |  | Kayıtta gelen belge bağını kaldır | 34 |
| `Allow Posting From DateFormula` | DateFormula |  | İzin verilen ilk tarih formülü | 35 |
| `Allow Posting To DateFormula` | DateFormula |  | İzin verilen son tarih formülü | 36 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Bal. Account Type = IC Partner iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |

## Gen. Jnl. Allocation

Yinelenen günlük satırlarının hesaplara dağıtımı

> Tablo numarası 221. SQL adı: Business Central'da `[ŞİRKET ADI$Gen_ Jnl_ Allocation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Gen_ Jnl_ Allocation]`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Journal Line No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Journal Line No.` | Integer |  | Günlük satırı numarası | 3 |
| `Line No.` | Integer |  | Satır numarası | 4 |
| `Account No.` | Code | 20 | Hesap numarası | 5 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 6 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 7 |
| `Allocation Quantity` | Decimal |  | Dağıtım miktarı | 8 |
| `Allocation %` | Decimal |  | Dağıtım oranı (%) | 9 |
| `Amount` | Decimal |  | Tutar | 10 |
| `Gen. Posting Type` | Enum |  | Genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 11 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 12 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 13 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 14 |
| `VAT Amount` | Decimal |  | KDV tutarı | 15 |
| `VAT %` | Decimal |  | KDV oranı (%) | 16 |
| `Account Name` | Text | 100 | Hesap adı; FlowField, SQL'de yok, kaynağı G/L Account | 17 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 18 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 19 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 20 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 21 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 22 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 23 |
| `Additional-Currency Amount` | Decimal |  | Tutar, ek raporlama para biriminde | 24 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Journal Line No.` | [`Gen. Journal Line`](#gen-journal-line) | Line No. ile eşleşir; Journal Template Name = Journal Template Name; Journal Batch Name = Journal Batch Name |
| `Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Posted Gen. Journal Batch

Kaydedilmiş genel günlük gruplarının kopyası

> Tablo numarası 182. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Gen_ Journal Batch$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Gen_ Journal Batch]`.

**Birincil anahtar:** `Journal Template Name`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Name` | Code | 10 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Reason Code` | Code | 10 | Neden kodu | 4 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 5 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 6 |
| `No. Series` | Code | 20 | Numara serisi | 7 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 8 |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | KDV ayarı günlük satırlarına kopyalansın | 9 |
| `Allow VAT Difference` | Boolean |  | KDV farkına izin ver | 10 |
| `Allow Payment Export` | Boolean |  | Ödeme dosyası üretimine izin ver | 11 |
| `Bank Statement Import Format` | Code | 20 | Banka ekstresi içe aktarma biçimi | 12 |
| `Suggest Balancing Amount` | Boolean |  | Karşı tutarı öner | 23 |
| `Copy to Posted Jnl. Lines` | Boolean |  | Satırları kaydedilmiş günlüğe kopyala | 31 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Bank Statement Import Format` | [`Bank Export/Import Setup`](04-banka-odeme.md#bank-exportimport-setup) | Code ile eşleşir |

## Posted Gen. Journal Line

Kaydedilmiş genel günlük satırlarının kopyası

> Tablo numarası 181. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Gen_ Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Gen_ Journal Line]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`; Automatic Account Codes `$639580c8-7356-11ed-a1eb-0242ac120002`.

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Account Type` | Enum |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 3 |
| `Account No.` | Code | 20 | Hesap numarası | 4 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 5 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 6 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `VAT %` | Decimal |  | KDV oranı (%) | 10 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 11 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 12 |
| `Amount` | Decimal |  | Tutar | 13 |
| `Debit Amount` | Decimal |  | Borç tutarı | 14 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 15 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 16 |
| `Balance (LCY)` | Decimal |  | Bakiye, yerel para biriminde | 17 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 18 |
| `Sales/Purch. (LCY)` | Decimal |  | KDV hariç satış veya alış tutarı, yerel para biriminde | 19 |
| `Profit (LCY)` | Decimal |  | Kâr, yerel para biriminde | 20 |
| `Inv. Discount (LCY)` | Decimal |  | Fatura iskontosu, yerel para biriminde | 21 |
| `Bill-to/Pay-to No.` | Code | 20 | Fatura kesilen müşteri veya ödeme yapılacak satıcı numarası | 22 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 23 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 24 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 25 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 26 |
| `Source Code` | Code | 10 | Kaynak kodu | 29 |
| `System-Created Entry` | Boolean |  | Sistem tarafından oluşturuldu | 30 |
| `On Hold` | Code | 3 | Beklemede işareti | 34 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 35 |
| `Applies-to Doc. No.` | Code | 20 | Kapatılacak belge numarası | 36 |
| `Due Date` | Date |  | Vade tarihi | 38 |
| `Pmt. Discount Date` | Date |  | Peşin ödeme iskontosu tarihi | 39 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 40 |
| `Job No.` | Code | 20 | Proje numarası | 42 |
| `Quantity` | Decimal |  | Miktar | 43 |
| `VAT Amount` | Decimal |  | KDV tutarı | 44 |
| `VAT Posting` | Option |  | KDV kaydı elle mi, otomatik mi (0 Otomatik KDV kaydı, 1 Elle KDV kaydı) | 45 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 47 |
| `Applies-to ID` | Code | 50 | Kapama işareti (aynı değeri taşıyan kayıtlar birlikte kapatılır) | 48 |
| `Business Unit Code` | Code | 20 | İş birimi kodu | 50 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 51 |
| `Reason Code` | Code | 10 | Neden kodu | 52 |
| `Recurring Method` | Enum |  | Yineleme yöntemi (0 boş, 1 F Sabit, 2 V Değişken, 3 B Bakiye, 4 RF Ters kayıtlı sabit, 5 RV Ters kayıtlı değişken, 6 RB Ters kayıtlı bakiye, 7 BD Boyuta göre bakiye, 8 RBD Boyuta göre ters kayıtlı bakiye) | 53 |
| `Expiration Date` | Date |  | Bitiş veya son kullanma tarihi | 54 |
| `Recurring Frequency` | DateFormula |  | Yineleme sıklığı | 55 |
| `Gen. Posting Type` | Enum |  | Genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 57 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 58 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 59 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 60 |
| `EU 3-Party Trade` | Boolean |  | AB üçlü ticareti | 61 |
| `Allow Application` | Boolean |  | Kapamaya izin ver | 62 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 63 |
| `Bal. Gen. Posting Type` | Enum |  | Karşı hesap: genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 64 |
| `Bal. Gen. Bus. Posting Group` | Code | 20 | Karşı hesap: genel iş muhasebe grubu | 65 |
| `Bal. Gen. Prod. Posting Group` | Code | 20 | Karşı hesap: genel ürün muhasebe grubu | 66 |
| `Bal. VAT Calculation Type` | Enum |  | Karşı hesap: KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 67 |
| `Bal. VAT %` | Decimal |  | Karşı hesap: KDV oranı (%) | 68 |
| `Bal. VAT Amount` | Decimal |  | Karşı hesap: KDV tutarı | 69 |
| `Bank Payment Type` | Enum |  | Banka ödeme türü (0 boş, 1 Bilgisayar çeki, 2 El çeki, 3 Elektronik ödeme, 4 Elektronik ödeme (IAT)) | 70 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 71 |
| `Bal. VAT Base Amount` | Decimal |  | Karşı hesap: KDV matrahı | 72 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 73 |
| `Print Posted Documents` | Boolean |  | Kaydedilen belgeleri yazdır | 74 |
| `Check Printed` | Boolean |  | Çek yazdırıldı | 75 |
| `Document Date` | Date |  | Belge tarihi | 76 |
| `External Document No.` | Code | 35 | Dış belge numarası | 77 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan) | 78 |
| `Source No.` | Code | 20 | Kaynak numarası | 79 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 80 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 82 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 83 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 84 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 85 |
| `Bal. Tax Area Code` | Code | 20 | Karşı hesap: satış vergisi bölgesi kodu | 86 |
| `Bal. Tax Liable` | Boolean |  | Karşı hesap: satış vergisine tabi mi | 87 |
| `Bal. Tax Group Code` | Code | 20 | Karşı hesap: satış vergisi grubu kodu | 88 |
| `Bal. Use Tax` | Boolean |  | Karşı hesap: kullanım vergisi | 89 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 90 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 91 |
| `Bal. VAT Bus. Posting Group` | Code | 20 | Karşı hesap: KDV iş muhasebe grubu | 92 |
| `Bal. VAT Prod. Posting Group` | Code | 20 | Karşı hesap: KDV ürün muhasebe grubu | 93 |
| `Additional-Currency Posting` | Option |  | Ek raporlama para birimi kaydı (0 Yok, 1 Yalnızca tutar, 2 Yalnızca ek para birimi tutarı) | 95 |
| `FA Add.-Currency Factor` | Decimal |  | Duran varlık için ek para birimi çarpanı | 98 |
| `Source Currency Code` | Code | 10 | Kaynak para birimi kodu | 99 |
| `Source Currency Amount` | Decimal |  | Kaynak para biriminde tutar | 100 |
| `Source Curr. VAT Base Amount` | Decimal |  | KDV matrahı, kaynak para biriminde | 101 |
| `Source Curr. VAT Amount` | Decimal |  | KDV tutarı, kaynak para biriminde | 102 |
| `VAT Base Discount %` | Decimal |  | KDV matrahı iskontosu (%) | 103 |
| `VAT Amount (LCY)` | Decimal |  | KDV tutarı, yerel para biriminde | 104 |
| `VAT Base Amount (LCY)` | Decimal |  | KDV matrahı, yerel para biriminde | 105 |
| `Bal. VAT Amount (LCY)` | Decimal |  | Karşı hesap: KDV tutarı, yerel para biriminde | 106 |
| `Bal. VAT Base Amount (LCY)` | Decimal |  | Karşı hesap: KDV matrahı, yerel para biriminde | 107 |
| `Reversing Entry` | Boolean |  | Ters kayıt satırı | 108 |
| `Allow Zero-Amount Posting` | Boolean |  | Sıfır tutarlı kayda izin ver | 109 |
| `Ship-to/Order Address Code` | Code | 10 | Sevk veya sipariş adresi kodu | 110 |
| `VAT Difference` | Decimal |  | KDV farkı | 111 |
| `Bal. VAT Difference` | Decimal |  | Karşı hesap: KDV farkı | 112 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 113 |
| `IC Direction` | Enum |  | Şirketler arası yön (0 Giden, 1 Gelen) | 114 |
| `IC Partner Transaction No.` | Integer |  | Şirketler arası ortağın işlem numarası | 117 |
| `Sell-to/Buy-from No.` | Code | 20 | Müşteri veya satıcı numarası | 118 |
| `VAT Registration No.` | Text | 20 | Vergi kimlik numarası (KDV sicil no) | 119 |
| `Country/Region Code` | Code | 10 | Ülke/bölge kodu | 120 |
| `Prepayment` | Boolean |  | Ön ödeme (avans) | 121 |
| `Financial Void` | Boolean |  | Çekin mali iptali | 122 |
| `Copy VAT Setup to Jnl. Lines` | Boolean |  | KDV ayarı günlük satırlarına kopyalansın | 123 |
| `VAT Base Before Pmt. Disc.` | Decimal |  | Peşin iskontosundan önceki KDV matrahı | 125 |
| `Orig. Pmt. Disc. Possible` | Decimal |  | İlk kullanılabilir peşin iskontosu | 126 |
| `Orig. Pmt. Disc. Possible(LCY)` | Decimal |  | İlk kullanılabilir peşin iskontosu, yerel para biriminde | 127 |
| `IC Account Type` | Enum |  | Şirketler arası hesap türü (0 Ana hesap, 1 Banka hesabı) | 130 |
| `IC Account No.` | Code | 20 | Şirketler arası hesap numarası | 131 |
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 146 |
| `Spend Request Close` | Boolean |  | Harcama talebini kapat | 147 |
| `Job Queue Status` | Enum |  | İş kuyruğu durumu (0 boş, 1 Kayıt için sırada, 2 Hata, 3 Kayıt) | 160 |
| `Job Queue Entry ID` | Guid |  | İş kuyruğu kaydı | 161 |
| `Incoming Document Entry No.` | Integer |  | Gelen belge kayıt numarası | 165 |
| `Creditor No.` | Code | 20 | Alacaklı numarası | 170 |
| `Payment Reference` | Code | 50 | Ödeme referansı | 171 |
| `Payment Method Code` | Code | 10 | Ödeme yöntemi kodu | 172 |
| `Applies-to Ext. Doc. No.` | Code | 35 | Kapatılacak dış belge numarası | 173 |
| `Invoice Received Date` | Date |  | Faturanın alındığı tarih | 175 |
| `Recipient Bank Account` | Code | 20 | Alıcının banka hesabı | 288 |
| `Message to Recipient` | Text | 140 | Alıcıya mesaj | 289 |
| `Exported to Payment File` | Boolean |  | Ödeme dosyasına aktarıldı | 290 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Job Task No.` | Code | 20 | Proje görevi numarası | 1001 |
| `Job Unit Price (LCY)` | Decimal |  | Proje birim fiyatı, yerel para biriminde | 1002 |
| `Job Total Price (LCY)` | Decimal |  | Proje toplam fiyatı, yerel para biriminde | 1003 |
| `Job Quantity` | Decimal |  | Proje miktarı | 1004 |
| `Job Unit Cost (LCY)` | Decimal |  | Proje birim maliyeti, yerel para biriminde | 1005 |
| `Job Line Discount %` | Decimal |  | Proje satır iskontosu (%) | 1006 |
| `Job Line Disc. Amount (LCY)` | Decimal |  | Proje satır iskontosu tutarı, yerel para biriminde | 1007 |
| `Job Unit Of Measure Code` | Code | 10 | Proje ölçü birimi kodu | 1008 |
| `Job Line Type` | Enum |  | Proje satır türü (0 boş, 1 Bütçe, 2 Faturalanabilir, 3 Bütçe ve faturalanabilir) | 1009 |
| `Job Unit Price` | Decimal |  | Proje birim fiyatı | 1010 |
| `Job Total Price` | Decimal |  | Proje toplam fiyatı | 1011 |
| `Job Unit Cost` | Decimal |  | Proje birim maliyeti | 1012 |
| `Job Total Cost` | Decimal |  | Proje toplam maliyeti | 1013 |
| `Job Line Discount Amount` | Decimal |  | Proje satır iskontosu tutarı | 1014 |
| `Job Line Amount` | Decimal |  | Proje satır tutarı | 1015 |
| `Job Total Cost (LCY)` | Decimal |  | Proje toplam maliyeti, yerel para biriminde | 1016 |
| `Job Line Amount (LCY)` | Decimal |  | Proje satır tutarı, yerel para biriminde | 1017 |
| `Job Currency Factor` | Decimal |  | Proje kur çarpanı | 1018 |
| `Job Currency Code` | Code | 10 | Proje para birimi kodu | 1019 |
| `Job Planning Line No.` | Integer |  | Proje planlama satırı numarası | 1020 |
| `Job Remaining Qty.` | Decimal |  | Projede kalan miktar | 1030 |
| `Direct Debit Mandate ID` | Code | 35 | Otomatik tahsilat talimatı numarası | 1200 |
| `Data Exch. Entry No.` | Integer |  | Veri alışverişi kayıt numarası | 1220 |
| `Payer Information` | Text | 50 | Ödeyen bilgisi | 1221 |
| `Transaction Information` | Text | 100 | İşlem bilgisi | 1222 |
| `Data Exch. Line No.` | Integer |  | Veri alışverişi satır numarası | 1223 |
| `Applied Automatically` | Boolean |  | Kendiliğinden kapatıldı | 1224 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1700 |
| `Deferral Line No.` | Integer |  | Erteleme satır numarası | 1701 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Prod. Order No.` | Code | 20 | Üretim emri numarası | 5400 |
| `FA Posting Date` | Date |  | Duran varlık kayıt tarihi | 5600 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 boş, 1 Edinme maliyeti, 2 Amortisman, 3 Değer düşüklüğü, 4 Değer artışı, 5 Özel 1, 6 Özel 2, 7 Elden çıkarma, 8 Bakım, 11 Ek amortisman, 13 İstisnai amortisman) | 5601 |
| `Depreciation Book Code` | Code | 10 | Amortisman defteri kodu | 5602 |
| `Salvage Value` | Decimal |  | Hurda değeri | 5603 |
| `No. of Depreciation Days` | Integer |  | Amortisman gün sayısı | 5604 |
| `Depr. until FA Posting Date` | Boolean |  | Kayıt tarihine kadar amortisman ayır | 5605 |
| `Depr. Acquisition Cost` | Boolean |  | Edinme maliyetine amortisman ayır | 5606 |
| `Maintenance Code` | Code | 10 | Bakım kodu | 5609 |
| `Insurance No.` | Code | 20 | Sigorta poliçesi numarası | 5610 |
| `Budgeted FA No.` | Code | 20 | Bütçelenen duran varlık numarası | 5611 |
| `Duplicate in Depreciation Book` | Code | 10 | Kopyalanacak amortisman defteri | 5612 |
| `Use Duplication List` | Boolean |  | Kopyalama listesini kullan | 5613 |
| `FA Reclassification Entry` | Boolean |  | Yeniden sınıflama kaydı | 5614 |
| `FA Error Entry No.` | Integer |  | Hatalı duran varlık kaydının numarası | 5615 |
| `Index Entry` | Boolean |  | Endeksleme kaydı | 5616 |
| `Source Line No.` | Integer |  | Kaynak satır numarası | 5617 |
| `Comment` | Text | 250 | Yorum | 5618 |
| `Check Exported` | Boolean |  | Çek dışa aktarıldı | 5701 |
| `Check Transmitted` | Boolean |  | Çek iletildi | 5702 |
| `Non-Deductible VAT %` | Decimal |  | İndirilemeyen KDV oranı (%) | 6200 |
| `Non-Deductible VAT Base` | Decimal |  | İndirilemeyen KDV matrahı | 6201 |
| `Non-Deductible VAT Amount` | Decimal |  | İndirilemeyen KDV tutarı | 6202 |
| `Non-Deductible VAT Base LCY` | Decimal |  | İndirilemeyen KDV matrahı, yerel para biriminde | 6203 |
| `Non-Deductible VAT Amount LCY` | Decimal |  | İndirilemeyen KDV tutarı, yerel para biriminde | 6204 |
| `Non-Deductible VAT Base ACY` | Decimal |  | İndirilemeyen KDV matrahı, ek raporlama para biriminde | 6205 |
| `Non-Deductible VAT Amount ACY` | Decimal |  | İndirilemeyen KDV tutarı, ek raporlama para biriminde | 6206 |
| `Non-Deductible VAT Diff.` | Decimal |  | İndirilemeyen KDV farkı | 6208 |
| `Account Id` | Guid |  | Hesap kaydının SystemId değeri | 8001 |
| `Customer Id` | Guid |  | Müşteri kaydının SystemId değeri | 8002 |
| `Applies-to Invoice Id` | Guid |  | Kapatılacak faturanın SystemId değeri | 8003 |
| `Contact Graph Id` | Text | 250 | İlgili kişinin Microsoft Graph kimliği | 8004 |
| `Last Modified DateTime` | DateTime |  | Son değişiklik tarihi ve saati | 8005 |
| `Journal Batch Id` | Guid |  | Günlük grubu kaydının SystemId değeri | 8006 |
| `Payment Method Id` | Guid |  | Ödeme yöntemi kaydının SystemId değeri | 8007 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 8010 |
| `Indentation` | Integer |  | Girinti düzeyi | 8011 |
| `Sust. Account No.` | Code | 20 | Sürdürülebilirlik hesabı numarası; Sustainability eklentisi | 6214 |
| `Sust. Account Name` | Text | 100 | Sürdürülebilirlik hesabı adı; Sustainability eklentisi | 6215 |
| `Sust. Account Category` | Code | 20 | Sürdürülebilirlik hesabı kategorisi; Sustainability eklentisi | 6216 |
| `Sust. Account Subcategory` | Code | 20 | Sürdürülebilirlik hesabı alt kategorisi; Sustainability eklentisi | 6217 |
| `Total Emission CO2` | Decimal |  | Toplam CO2 emisyonu; Sustainability eklentisi | 6218 |
| `Total Emission CH4` | Decimal |  | Toplam CH4 emisyonu; Sustainability eklentisi | 6219 |
| `Total Emission N2O` | Decimal |  | Toplam N2O emisyonu; Sustainability eklentisi | 6220 |
| `CO2e per Unit` | Decimal |  | Birim başına CO2 eşdeğeri; Sustainability eklentisi | 6221 |
| `Total CO2e` | Decimal |  | Toplam CO2 eşdeğeri; Sustainability eklentisi | 6222 |
| `Automatic Account Group` | Code | 10 | Otomatik hesap dağıtımı grubu; Automatic Account Codes eklentisi | 4851 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Account Type = Fixed Asset iken |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Account Type = Employee iken |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Bal. Account Type = IC Partner iken |
| `Bal. Account No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Bal. Account Type = Employee iken |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir; Account Type = Customer iken |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir; Account Type = Vendor iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Account Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |
| `Journal Batch Name` | [`Posted Gen. Journal Batch`](#posted-gen-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Bal. Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Bal. Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Source Type = Bank Account iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Asset iken |
| `Source No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Source Type = Employee iken |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `Bal. Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Bal. Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Bal. VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Bal. VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Source Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Bill-to/Pay-to No.; Account Type = Customer iken |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Bill-to/Pay-to No.; Account Type = Vendor iken |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Sell-to/Buy-from No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Sell-to/Buy-from No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `IC Account No.` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | No. ile eşleşir; IC Account Type = G/L Account iken |
| `IC Account No.` | [`IC Bank Account`](19-sirketler-arasi.md#ic-bank-account) | anahtarla eşleşir; IC Partner Code = IC Partner Code; Account Type = Customer iken; IC Account Type = Bank Account iken |
| `Spend Request No.` | [`Spend Request`](#spend-request) | No. ile eşleşir |
| `Incoming Document Entry No.` | [`Incoming Document`](21-sistem.md#incoming-document) | Entry No. ile eşleşir |
| `Payment Method Code` | [`Payment Method`](04-banka-odeme.md#payment-method) | Code ile eşleşir |
| `Recipient Bank Account` | [`Customer Bank Account`](02-musteri.md#customer-bank-account) | Code ile eşleşir; Customer No. = Account No.; Account Type = Customer iken |
| `Recipient Bank Account` | [`Vendor Bank Account`](03-satici.md#vendor-bank-account) | Code ile eşleşir; Vendor No. = Account No.; Account Type = Vendor iken |
| `Recipient Bank Account` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Employee No. Filter = Account No.; Account Type = Employee iken |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Job Task No.` | [`Job Task`](12-proje-kaynak.md#job-task) | Job Task No. ile eşleşir; Job No. = Job No. |
| `Job Unit Of Measure Code` | [`Unit of Measure`](08-stok.md#unit-of-measure) | Code ile eşleşir |
| `Direct Debit Mandate ID` | [`SEPA Direct Debit Mandate`](04-banka-odeme.md#sepa-direct-debit-mandate) | ID ile eşleşir; Customer No. = Account No.; Account Type = Customer iken |
| `Data Exch. Entry No.` | [`Data Exch.`](23-veri-entegrasyon.md#data-exch) | Entry No. ile eşleşir |
| `Deferral Code` | [`Deferral Template`](#deferral-template) | Deferral Code ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |
| `Depreciation Book Code` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `Maintenance Code` | [`Maintenance`](13-duran-varlik.md#maintenance) | Code ile eşleşir |
| `Insurance No.` | [`Insurance`](13-duran-varlik.md#insurance) | No. ile eşleşir |
| `Budgeted FA No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir |
| `Duplicate in Depreciation Book` | [`Depreciation Book`](13-duran-varlik.md#depreciation-book) | Code ile eşleşir |
| `FA Error Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Entry No. ile eşleşir |
| `Account Id` | [`G/L Account`](#gl-account) | SystemId ile eşleşir |
| `Customer Id` | [`Customer`](02-musteri.md#customer) | SystemId ile eşleşir |
| `Applies-to Invoice Id` | [`Sales Invoice Header`](05-satis.md#sales-invoice-header) | SystemId ile eşleşir |
| `Journal Batch Id` | [`Gen. Journal Batch`](#gen-journal-batch) | SystemId ile eşleşir |
| `Payment Method Id` | [`Payment Method`](04-banka-odeme.md#payment-method) | SystemId ile eşleşir |
| `G/L Register No.` | [`G/L Register`](#gl-register) | No. ile eşleşir |
| `Sust. Account No.` | [`Sustainability Account`](27-surdurulebilirlik.md#sustainability-account) | No. ile eşleşir |
| `Sust. Account Category` | [`Sustain. Account Category`](27-surdurulebilirlik.md#sustain-account-category) | Code ile eşleşir |
| `Sust. Account Subcategory` | [`Sustain. Account Subcategory`](27-surdurulebilirlik.md#sustain-account-subcategory) | Code ile eşleşir; Category Code = Sust. Account Category |
| `Automatic Account Group` | [`Automatic Account Header`](29-diger-eklentiler.md#automatic-account-header) | No. ile eşleşir |

## Standard General Journal

Tekrar kullanılan standart günlük başlıkları

> Tablo numarası 750. SQL adı: Business Central'da `[ŞİRKET ADI$Standard General Journal$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard General Journal]`.

**Birincil anahtar:** `Journal Template Name`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Code` | Code | 10 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |

## Standard General Journal Line

Tekrar kullanılan standart günlük satırları

> Tablo numarası 751. SQL adı: Business Central'da `[ŞİRKET ADI$Standard General Journal Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Standard General Journal Line]`.

**Birincil anahtar:** `Journal Template Name`, `Standard Journal Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Account Type` | Enum |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 3 |
| `Account No.` | Code | 20 | Hesap numarası | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 6 |
| `Description` | Text | 100 | Açıklama | 8 |
| `VAT %` | Decimal |  | KDV oranı (%) | 10 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 11 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 12 |
| `Amount` | Decimal |  | Tutar | 13 |
| `Debit Amount` | Decimal |  | Borç tutarı | 14 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 15 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 16 |
| `Balance (LCY)` | Decimal |  | Bakiye, yerel para biriminde | 17 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 18 |
| `Sales/Purch. (LCY)` | Decimal |  | KDV hariç satış veya alış tutarı, yerel para biriminde | 19 |
| `Profit (LCY)` | Decimal |  | Kâr, yerel para biriminde | 20 |
| `Inv. Discount (LCY)` | Decimal |  | Fatura iskontosu, yerel para biriminde | 21 |
| `Bill-to/Pay-to No.` | Code | 20 | Fatura kesilen müşteri veya ödeme yapılacak satıcı numarası | 22 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 23 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 24 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 25 |
| `Salespers./Purch. Code` | Code | 20 | Satış veya satınalma temsilcisi kodu | 26 |
| `Source Code` | Code | 10 | Kaynak kodu | 29 |
| `On Hold` | Code | 3 | Beklemede işareti | 34 |
| `Applies-to Doc. Type` | Enum |  | Kapatılacak belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 35 |
| `Payment Discount %` | Decimal |  | Peşin ödeme iskontosu (%) | 40 |
| `Job No.` | Code | 20 | Proje numarası | 42 |
| `Quantity` | Decimal |  | Miktar | 43 |
| `VAT Amount` | Decimal |  | KDV tutarı | 44 |
| `Payment Terms Code` | Code | 10 | Ödeme koşulu kodu | 47 |
| `Business Unit Code` | Code | 20 | İş birimi kodu | 50 |
| `Standard Journal Code` | Code | 10 | Standart günlük kodu | 51 |
| `Reason Code` | Code | 10 | Neden kodu | 52 |
| `Gen. Posting Type` | Enum |  | Genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 57 |
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 58 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 59 |
| `VAT Calculation Type` | Enum |  | KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 60 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 63 |
| `Bal. Gen. Posting Type` | Enum |  | Karşı hesap: genel kayıt türü (0 boş, 1 Alış, 2 Satış, 3 Mutabakat) | 64 |
| `Bal. Gen. Bus. Posting Group` | Code | 20 | Karşı hesap: genel iş muhasebe grubu | 65 |
| `Bal. Gen. Prod. Posting Group` | Code | 20 | Karşı hesap: genel ürün muhasebe grubu | 66 |
| `Bal. VAT Calculation Type` | Enum |  | Karşı hesap: KDV hesaplama türü (0 Normal KDV, 1 Sorumlu sıfatıyla KDV, 2 Tamamı KDV, 3 Satış vergisi, 4 KDV'ye tabi değil) | 67 |
| `Bal. VAT %` | Decimal |  | Karşı hesap: KDV oranı (%) | 68 |
| `Bal. VAT Amount` | Decimal |  | Karşı hesap: KDV tutarı | 69 |
| `Bank Payment Type` | Enum |  | Banka ödeme türü (0 boş, 1 Bilgisayar çeki, 2 El çeki, 3 Elektronik ödeme, 4 Elektronik ödeme (IAT)) | 70 |
| `VAT Base Amount` | Decimal |  | KDV matrahı | 71 |
| `Bal. VAT Base Amount` | Decimal |  | Karşı hesap: KDV matrahı | 72 |
| `Correction` | Boolean |  | Düzeltme kaydı (borç/alacak eksi tutarla) | 73 |
| `External Document No.` | Code | 35 | Dış belge numarası | 77 |
| `Source Type` | Option |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık) | 78 |
| `Source No.` | Code | 20 | Kaynak numarası | 79 |
| `Posting No. Series` | Code | 20 | Kayıt numara serisi | 80 |
| `Tax Area Code` | Code | 20 | Satış vergisi bölgesi kodu | 82 |
| `Tax Liable` | Boolean |  | Satış vergisine tabi mi | 83 |
| `Tax Group Code` | Code | 20 | Satış vergisi grubu kodu | 84 |
| `Use Tax` | Boolean |  | Kullanım vergisi | 85 |
| `Bal. Tax Area Code` | Code | 20 | Karşı hesap: satış vergisi bölgesi kodu | 86 |
| `Bal. Tax Liable` | Boolean |  | Karşı hesap: satış vergisine tabi mi | 87 |
| `Bal. Tax Group Code` | Code | 20 | Karşı hesap: satış vergisi grubu kodu | 88 |
| `Bal. Use Tax` | Boolean |  | Karşı hesap: kullanım vergisi | 89 |
| `VAT Bus. Posting Group` | Code | 20 | KDV iş muhasebe grubu | 90 |
| `VAT Prod. Posting Group` | Code | 20 | KDV ürün muhasebe grubu | 91 |
| `Bal. VAT Bus. Posting Group` | Code | 20 | Karşı hesap: KDV iş muhasebe grubu | 92 |
| `Bal. VAT Prod. Posting Group` | Code | 20 | Karşı hesap: KDV ürün muhasebe grubu | 93 |
| `Ship-to/Order Address Code` | Code | 10 | Sevk veya sipariş adresi kodu | 110 |
| `VAT Difference` | Decimal |  | KDV farkı | 111 |
| `Bal. VAT Difference` | Decimal |  | Karşı hesap: KDV farkı | 112 |
| `IC Partner Code` | Code | 20 | Şirketler arası ortak kodu | 113 |
| `Sell-to/Buy-from No.` | Code | 20 | Müşteri veya satıcı numarası | 118 |
| `IC Account Type` | Enum |  | Şirketler arası hesap türü (0 Ana hesap, 1 Banka hesabı) | 130 |
| `IC Account No.` | Code | 20 | Şirketler arası hesap numarası | 131 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Campaign No.` | Code | 20 | Kampanya numarası | 5050 |
| `Index Entry` | Boolean |  | Endeksleme kaydı | 5616 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Account Type = G/L Account iken |
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Account Type = Fixed Asset iken |
| `Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Account Type = IC Partner iken |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Bal. Account No.` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir; Bal. Account Type = IC Partner iken |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Bill-to/Pay-to No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Bill-to/Pay-to No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir; Account Type = Customer iken |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir; Account Type = Vendor iken |
| `Posting Group` | [`FA Posting Group`](13-duran-varlik.md#fa-posting-group) | Code ile eşleşir; Account Type = Fixed Asset iken |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Salespers./Purch. Code` | [`Salesperson/Purchaser`](16-crm.md#salespersonpurchaser) | Code ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Job No.` | [`Job`](12-proje-kaynak.md#job) | No. ile eşleşir |
| `Payment Terms Code` | [`Payment Terms`](02-musteri.md#payment-terms) | Code ile eşleşir |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |
| `Standard Journal Code` | [`Standard General Journal`](#standard-general-journal) | Code ile eşleşir |
| `Reason Code` | [`Reason Code`](20-genel.md#reason-code) | Code ile eşleşir |
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Bal. Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Bal. Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Source Type = Bank Account iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Asset iken |
| `Posting No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `Bal. Tax Area Code` | [`Tax Area`](17-kdv-vergi.md#tax-area) | Code ile eşleşir |
| `Bal. Tax Group Code` | [`Tax Group`](17-kdv-vergi.md#tax-group) | Code ile eşleşir |
| `VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Bal. VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |
| `Bal. VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |
| `Ship-to/Order Address Code` | [`Ship-to Address`](02-musteri.md#ship-to-address) | Code ile eşleşir; Customer No. = Bill-to/Pay-to No.; Account Type = Customer iken |
| `Ship-to/Order Address Code` | [`Order Address`](03-satici.md#order-address) | Code ile eşleşir; Vendor No. = Bill-to/Pay-to No.; Account Type = Vendor iken |
| `IC Partner Code` | [`IC Partner`](19-sirketler-arasi.md#ic-partner) | Code ile eşleşir |
| `Sell-to/Buy-from No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Sell-to/Buy-from No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `IC Account No.` | [`IC G/L Account`](19-sirketler-arasi.md#ic-gl-account) | No. ile eşleşir; IC Account Type = G/L Account iken |
| `IC Account No.` | [`IC Bank Account`](19-sirketler-arasi.md#ic-bank-account) | anahtarla eşleşir; IC Partner Code = IC Partner Code; Account Type = Customer iken; IC Account Type = Bank Account iken |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Campaign No.` | [`Campaign`](16-crm.md#campaign) | No. ile eşleşir |

## Reversal Entry

Ters kayıt işlemi sırasında hazırlanan satırlar

> Tablo numarası 179. SQL adı: Business Central'da `[ŞİRKET ADI$Reversal Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Reversal Entry]`.

**Birincil anahtar:** `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Line No.` | Integer |  | Satır numarası | 1 |
| `Entry Type` | Enum |  | Hareket türü (0 boş, 1 Ana hesap, 2 Müşteri, 3 Satıcı, 4 Banka hesabı, 5 Duran varlık, 6 Bakım, 7 KDV, 8 Çalışan, 2625 İstatistik hesabı) | 2 |
| `Entry No.` | Integer |  | Kayıt numarası | 3 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 4 |
| `Source Code` | Code | 10 | Kaynak kodu | 5 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 6 |
| `Transaction No.` | Integer |  | İşlem (fiş) numarası | 7 |
| `Source Type` | Enum |  | Kaynak türü (0 boş, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan) | 8 |
| `Source No.` | Code | 20 | Kaynak numarası | 9 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 10 |
| `Description` | Text | 100 | Açıklama | 11 |
| `Amount` | Decimal |  | Tutar | 12 |
| `Debit Amount` | Decimal |  | Borç tutarı | 13 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 14 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 15 |
| `Debit Amount (LCY)` | Decimal |  | Borç tutarı, yerel para biriminde | 16 |
| `Credit Amount (LCY)` | Decimal |  | Alacak tutarı, yerel para biriminde | 17 |
| `VAT Amount` | Decimal |  | KDV tutarı | 18 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 19 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 20 |
| `Document No.` | Code | 20 | Belge numarası | 21 |
| `Account No.` | Code | 20 | Hesap numarası | 22 |
| `Account Name` | Text | 100 | Hesap adı | 23 |
| `Bal. Account Type` | Enum |  | Karşı hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Duran varlık, 5 Şirketler arası ortak, 6 Çalışan, 10 Dağıtım hesabı) | 25 |
| `Bal. Account No.` | Code | 20 | Karşı hesap numarası | 26 |
| `FA Posting Category` | Enum |  | Duran varlık kayıt kategorisi (0 boş, 1 Elden çıkarma, 2 Elden çıkarma karşı kaydı) | 27 |
| `FA Posting Type` | Enum |  | Duran varlık kayıt türü (0 boş, 1 Edinme maliyeti, 2 Amortisman, 3 Değer düşüklüğü, 4 Değer artışı, 5 Özel 1, 6 Özel 2, 7 Elden çıkarma geliri, 8 Hurda değeri, 9 Kâr/zarar, 10 Elden çıkarmada defter değeri) | 28 |
| `Reversal Type` | Option |  | Ters kayıt türü (0 İşlem, 1 Defter) | 30 |
| `Source Currency Amount` | Decimal |  | Kaynak para biriminde tutar | 31 |
| `Source Currency VAT Amount` | Decimal |  | Kaynak para biriminde KDV tutarı | 32 |
| `Source Currency Code` | Code | 10 | Kaynak para birimi kodu | 33 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Entry No.` | [`G/L Entry`](#gl-entry) | Entry No. ile eşleşir; Entry Type = G/L Account iken |
| `Entry No.` | [`Cust. Ledger Entry`](02-musteri.md#cust-ledger-entry) | Entry No. ile eşleşir; Entry Type = Customer iken |
| `Entry No.` | [`Vendor Ledger Entry`](03-satici.md#vendor-ledger-entry) | Entry No. ile eşleşir; Entry Type = Vendor iken |
| `Entry No.` | [`Bank Account Ledger Entry`](04-banka-odeme.md#bank-account-ledger-entry) | Entry No. ile eşleşir; Entry Type = Bank Account iken |
| `Entry No.` | [`FA Ledger Entry`](13-duran-varlik.md#fa-ledger-entry) | Entry No. ile eşleşir; Entry Type = Fixed Asset iken |
| `Entry No.` | [`Maintenance Ledger Entry`](13-duran-varlik.md#maintenance-ledger-entry) | Entry No. ile eşleşir; Entry Type = Maintenance iken |
| `Entry No.` | [`VAT Entry`](17-kdv-vergi.md#vat-entry) | Entry No. ile eşleşir; Entry Type = VAT iken |
| `Entry No.` | [`Employee Ledger Entry`](14-insan-kaynaklari.md#employee-ledger-entry) | Entry No. ile eşleşir; Entry Type = Employee iken |
| `G/L Register No.` | [`G/L Register`](#gl-register) | No. ile eşleşir |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |
| `Source No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Source Type = Customer iken |
| `Source No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Source Type = Vendor iken |
| `Source No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Source Type = Bank Account iken |
| `Source No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Source Type = Fixed Asset iken |
| `Source No.` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir; Source Type = Employee iken |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Bal. Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Bal. Account Type = G/L Account iken |
| `Bal. Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Bal. Account Type = Customer iken |
| `Bal. Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Bal. Account Type = Vendor iken |
| `Bal. Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Bal. Account Type = Bank Account iken |
| `Bal. Account No.` | [`Fixed Asset`](13-duran-varlik.md#fixed-asset) | No. ile eşleşir; Bal. Account Type = Fixed Asset iken |
| `Source Currency Code` | [`Currency`](#currency) | Code ile eşleşir |

## General Ledger Setup

Genel muhasebe kurulumu (tek satır)

> Tablo numarası 98. SQL adı: Business Central'da `[ŞİRKET ADI$General Ledger Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$General Ledger Setup]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`; Withholding Tax `$c31ee575-3fc7-4388-98ee-d75aa2fc5f87`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Allow Posting From` | Date |  | Kayda izin verilen ilk tarih | 2 |
| `Allow Posting To` | Date |  | Kayda izin verilen son tarih | 3 |
| `Register Time` | Boolean |  | Kullanıcı süresini kaydet | 4 |
| `Allow Deferral Posting From` | Date |  | Erteleme kaydına izin verilen ilk tarih | 5 |
| `Allow Deferral Posting To` | Date |  | Erteleme kaydına izin verilen son tarih | 6 |
| `VAT Reporting Date` | Enum |  | KDV raporlama tarihinin varsayılanı (0 Kayıt tarihi, 1 Belge tarihi) | 7 |
| `VAT Reporting Date Usage` | Enum |  | KDV raporlama tarihi kullanımı (0 Açık, 1 Açık (değiştirilemez), 2 Kapalı) | 8 |
| `Pmt. Disc. Excl. VAT` | Boolean |  | Peşin iskontosu KDV hariç hesaplanır | 28 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 41 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 42 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 43 |
| `Cust. Balances Due` | Decimal |  | Vadesi gelen müşteri bakiyesi; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 44 |
| `Vendor Balances Due` | Decimal |  | Vadesi gelen satıcı bakiyesi; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 45 |
| `Unrealized VAT` | Boolean |  | Gerçekleşmemiş KDV kullanılıyor | 48 |
| `Adjust for Payment Disc.` | Boolean |  | Peşin iskontosunda KDV düzeltilir | 49 |
| `Post with Job Queue` | Boolean |  | İş kuyruğuyla kaydet | 50 |
| `Job Queue Category Code` | Code | 10 | İş kuyruğu kategorisi kodu | 51 |
| `Job Queue Priority for Post` | Integer |  | Kaydetme işinin önceliği | 52 |
| `Post & Print with Job Queue` | Boolean |  | İş kuyruğuyla kaydet ve yazdır | 53 |
| `Job Q. Prio. for Post & Print` | Integer |  | Kaydet ve yazdır işinin önceliği | 54 |
| `Notify On Success` | Boolean |  | Başarıda bildir | 55 |
| `Mark Cr. Memos as Corrections` | Boolean |  | Alacak dekontlarını düzeltme olarak işaretle | 56 |
| `Local Address Format` | Option |  | Yerel adres biçimi (0 Posta kodu ve il, 1 İl ve posta kodu, 2 İl, bölge ve posta kodu, 3 Boş satır, posta kodu ve il) | 57 |
| `Inv. Rounding Precision (LCY)` | Decimal |  | Fatura yuvarlama hassasiyeti, yerel para biriminde | 58 |
| `Inv. Rounding Type (LCY)` | Option |  | Fatura yuvarlama türü, yerel para biriminde (0 En yakın, 1 Yukarı, 2 Aşağı) | 59 |
| `Local Cont. Addr. Format` | Option |  | Yerel ilgili kişi adres biçimi (0 İlk, 1 Şirket adından sonra, 2 Son) | 60 |
| `Report Output Type` | Enum |  | Rapor çıktı türü (0 PDF, 3 Yazdır) | 61 |
| `Bank Account Nos.` | Code | 20 | Banka hesabı numara serisi | 63 |
| `Spend Request No. Series` | Code | 20 | Harcama talebi numara serisi | 64 |
| `Summarize G/L Entries` | Boolean |  | Muhasebe kayıtlarını özetle | 65 |
| `Amount Decimal Places` | Text | 5 | Tutarların ondalık basamakları | 66 |
| `Unit-Amount Decimal Places` | Text | 5 | Birim tutarların ondalık basamakları | 67 |
| `Additional Reporting Currency` | Code | 10 | Ek raporlama para birimi | 68 |
| `VAT Tolerance %` | Decimal |  | KDV toleransı (%) | 69 |
| `EMU Currency` | Boolean |  | AB para birliği üyesi | 70 |
| `LCY Code` | Code | 10 | Yerel para biriminin kodu | 71 |
| `VAT Exchange Rate Adjustment` | Enum |  | KDV kur farkı düzeltmesi (0 Düzeltme yok, 1 Tutarı düzelt, 2 Ek para birimi tutarını düzelt) | 72 |
| `Amount Rounding Precision` | Decimal |  | Tutar yuvarlama hassasiyeti | 73 |
| `Unit-Amount Rounding Precision` | Decimal |  | Birim tutar yuvarlama hassasiyeti | 74 |
| `Appln. Rounding Precision` | Decimal |  | Kapama yuvarlama hassasiyeti | 75 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 79 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 80 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 81 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 82 |
| `Shortcut Dimension 3 Code` | Code | 20 | 3. kısayol boyutu değeri kodu | 83 |
| `Shortcut Dimension 4 Code` | Code | 20 | 4. kısayol boyutu değeri kodu | 84 |
| `Shortcut Dimension 5 Code` | Code | 20 | 5. kısayol boyutu değeri kodu | 85 |
| `Shortcut Dimension 6 Code` | Code | 20 | 6. kısayol boyutu değeri kodu | 86 |
| `Shortcut Dimension 7 Code` | Code | 20 | 7. kısayol boyutu değeri kodu | 87 |
| `Shortcut Dimension 8 Code` | Code | 20 | 8. kısayol boyutu değeri kodu | 88 |
| `Max. VAT Difference Allowed` | Decimal |  | İzin verilen en çok KDV farkı | 89 |
| `VAT Rounding Type` | Option |  | KDV yuvarlama türü (0 En yakın, 1 Yukarı, 2 Aşağı) | 90 |
| `Pmt. Disc. Tolerance Posting` | Option |  | Peşin iskontosu tolerans kaydı (0 Ödeme toleransı hesapları, 1 Peşin iskontosu hesapları) | 92 |
| `Payment Discount Grace Period` | DateFormula |  | Peşin iskontosu ek süresi | 93 |
| `Payment Tolerance %` | Decimal |  | Ödeme toleransı (%) | 94 |
| `Max. Payment Tolerance Amount` | Decimal |  | En çok ödeme toleransı tutarı | 95 |
| `Allow G/L Acc. Deletion Before` | Date |  | Bu tarihten önce hareketi olan hesabın silinmesine izin | 97 |
| `Check G/L Account Usage` | Boolean |  | Silmeden önce hesabın kullanımını denetle | 98 |
| `Payment Tolerance Posting` | Option |  | Ödeme toleransı kaydı (0 Ödeme toleransı hesapları, 1 Peşin iskontosu hesapları) | 99 |
| `Pmt. Disc. Tolerance Warning` | Boolean |  | Peşin iskontosu tolerans uyarısı | 100 |
| `Payment Tolerance Warning` | Boolean |  | Ödeme toleransı uyarısı | 101 |
| `Last IC Transaction No.` | Integer |  | Son şirketler arası işlem numarası | 102 |
| `Bill-to/Sell-to VAT Calc.` | Enum |  | KDV fatura müşterisine göre mi, sipariş müşterisine göre mi (0 Fatura müşterisi/ödeme satıcısı, 1 Sipariş müşterisi/satıcısı) | 103 |
| `Block Deletion of G/L Accounts` | Boolean |  | Ana hesap silmeyi engelle | 104 |
| `Fin. Rep. for Balance Sheet` | Code | 10 | Bilanço için mali rapor | 114 |
| `Fin. Rep. for Income Stmt.` | Code | 10 | Gelir tablosu için mali rapor | 115 |
| `Fin. Rep. for Cash Flow Stmt` | Code | 10 | Nakit akışı için mali rapor | 116 |
| `Fin. Rep. for Retained Earn.` | Code | 10 | Geçmiş yıl kârları için mali rapor | 117 |
| `Tax Invoice Renaming Threshold` | Decimal |  | Vergi faturası yeniden adlandırma eşiği | 120 |
| `Req.Country/Reg. Code in Addr.` | Boolean |  | Adreste ülke/bölge kodu zorunlu | 130 |
| `Print VAT specification in LCY` | Boolean |  | KDV dökümünü yerel para biriminde yazdır | 150 |
| `Prepayment Unrealized VAT` | Boolean |  | Ön ödemede gerçekleşmemiş KDV | 151 |
| `Payroll Trans. Import Format` | Code | 20 | Bordro işlemi içe aktarma biçimi | 160 |
| `Local Currency Symbol` | Text | 10 | Yerel para birimi simgesi | 162 |
| `Local Currency Description` | Text | 60 | Yerel para birimi açıklaması | 163 |
| `Show Amounts` | Option |  | Gösterilecek tutarlar (0 Yalnızca tutar, 1 Yalnızca borç/alacak, 2 Bütün tutarlar) | 164 |
| `Posting Preview Type` | Enum |  | Kayıt önizleme türü (0 Standart, 1 Genişletilmiş) | 169 |
| `SEPA Non-Euro Export` | Boolean |  | Avro dışı SEPA dosyasına izin ver | 170 |
| `SEPA Export w/o Bank Acc. Data` | Boolean |  | Banka hesabı verisi olmadan SEPA dosyasına izin ver | 171 |
| `Journal Templ. Name Mandatory` | Boolean |  | Günlük şablonu adı zorunlu | 175 |
| `Hide Payment Method Code` | Boolean |  | Ödeme yöntemi kodunu gizle | 176 |
| `Enable Data Check` | Boolean |  | Veri denetimi açık | 177 |
| `Document Retention Period` | Enum |  | Belge saklama süresi | 178 |
| `Apply Jnl. Template Name` | Code | 10 | Kapama kayıtlarının günlük şablonu | 180 |
| `Apply Jnl. Batch Name` | Code | 10 | Kapama kayıtlarının günlük grubu | 181 |
| `Job WIP Jnl. Template Name` | Code | 10 | Proje devam eden iş kayıtlarının günlük şablonu | 182 |
| `Job WIP Jnl. Batch Name` | Code | 10 | Proje devam eden iş kayıtlarının günlük grubu | 183 |
| `Adjust ARC Jnl. Template Name` | Code | 10 | Ek para birimi düzeltmesinin günlük şablonu | 184 |
| `Adjust ARC Jnl. Batch Name` | Code | 10 | Ek para birimi düzeltmesinin günlük grubu | 185 |
| `Bank Acc. Recon. Template Name` | Code | 10 | Banka mutabakatının günlük şablonu | 186 |
| `Bank Acc. Recon. Batch Name` | Code | 10 | Banka mutabakatının günlük grubu | 187 |
| `Control VAT Period` | Enum |  | KDV dönemi denetimi (0 Kapalıda engelle, gönderilende uyar, 1 Kapalı dönemde engelle, 2 Kapalı dönemde uyar, 3 Kapalı) | 188 |
| `Allow Query From Consolid.` | Boolean |  | Konsolidasyon için dışarıdan sorguya izin ver | 189 |
| `Acc. Receivables Category` | Integer |  | Ticari alacaklar kategorisi | 190 |
| `App. Dimension Posting` | Enum |  | Kapama kaydında kullanılacak boyutlar (0 Kaynak kaydın boyutları, 1 Boyut yok, 2 Ana hesabın boyutları) | 191 |
| `Hide Company Bank Account` | Boolean |  | Şirketin banka hesabını belgede gizle | 192 |
| `Check Source Curr. Consistency` | Boolean |  | Kaynak para birimi tutarlılığını denetle | 193 |
| `Acc. Payables Category` | Integer |  | Ticari borçlar kategorisi | 194 |
| `Fin. Rep. Period Type` | Enum |  | Mali raporların varsayılan dönem türü (0 Gün, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl, 5 Muhasebe dönemi) | 195 |
| `Fin. Rep. Neg. Amount Format` | Enum |  | Mali raporlarda eksi tutar gösterimi (0 Eksi işareti, 1 Parantez) | 196 |
| `Fin. Rep. Company Logo Pos.` | Enum |  | Mali raporlarda logo yeri (0 Logo yok, 1 Sol, 2 Orta, 3 Sağ) | 197 |
| `Fin. Rep. Bal. Sheet Row` | Code | 10 | Varsayılan bilanço satır tanımı | 198 |
| `Fin. Rep. Income Stmt. Row` | Code | 10 | Varsayılan gelir tablosu satır tanımı | 199 |
| `Fin. Rep. Cash Flow Stmt. Row` | Code | 10 | Varsayılan nakit akış satır tanımı | 200 |
| `Fin. Rep. Retained Earn. Row` | Code | 10 | Varsayılan geçmiş yıl kârları satır tanımı | 201 |
| `Fin. Rep. Bal. Sheet Column` | Code | 10 | Varsayılan bilanço sütun tanımı | 202 |
| `Fin. Rep. Net Change Column` | Code | 10 | Varsayılan net değişim sütun tanımı | 203 |
| `DefaultFinancialReportStatus` | Code | 10 | Mali raporun varsayılan durumu | 204 |
| `Allow Posting From DateFormula` | DateFormula |  | İzin verilen ilk tarih formülü | 205 |
| `Allow Posting To DateFormula` | DateFormula |  | İzin verilen son tarih formülü | 206 |
| `Use Concurrent Posting` | Boolean |  | Eşzamanlı kayda izin ver | 210 |
| `Show Currency` | Enum |  | Para birimi gösterimi (0 Hiçbir zaman, 1 Yalnızca yabancı para simgesi, 2 Yalnızca yabancı para kodu, 3 Yerel ve yabancı para simgesi, 4 Yerel ve yabancı para kodu) | 165 |
| `Currency Symbol Position` | Enum |  | Para birimi simgesinin yeri (0 Tutardan önce, 1 Tutardan sonra) | 166 |
| `Dimension Code Cust. Contr.` | Code | 20 | Müşteri sözleşmesi boyutunun kodu; Subscription Billing eklentisi | 8051 |
| `Enable Withholding Tax` | Boolean |  | Stopaj kullanılıyor; Withholding Tax eklentisi | 6784 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Job Queue Category Code` | [`Job Queue Category`](21-sistem.md#job-queue-category) | Code ile eşleşir |
| `Bank Account Nos.` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Spend Request No. Series` | [`No. Series`](20-genel.md#no-series) | Code ile eşleşir |
| `Additional Reporting Currency` | [`Currency`](#currency) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Global Dimension 2 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Shortcut Dimension 2 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Shortcut Dimension 3 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Shortcut Dimension 4 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Shortcut Dimension 5 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Shortcut Dimension 6 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Shortcut Dimension 7 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Shortcut Dimension 8 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Fin. Rep. for Balance Sheet` | [`Financial Report`](#financial-report) | Name ile eşleşir |
| `Fin. Rep. for Income Stmt.` | [`Financial Report`](#financial-report) | Name ile eşleşir |
| `Fin. Rep. for Cash Flow Stmt` | [`Financial Report`](#financial-report) | Name ile eşleşir |
| `Fin. Rep. for Retained Earn.` | [`Financial Report`](#financial-report) | Name ile eşleşir |
| `Payroll Trans. Import Format` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |
| `Apply Jnl. Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Apply Jnl. Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Apply Jnl. Template Name; Apply Jnl. Template Name ≠ '' iken |
| `Job WIP Jnl. Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Job WIP Jnl. Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Job WIP Jnl. Template Name; Job WIP Jnl. Template Name ≠ '' iken |
| `Adjust ARC Jnl. Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Adjust ARC Jnl. Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Adjust ARC Jnl. Template Name; Adjust ARC Jnl. Template Name ≠ '' iken |
| `Bank Acc. Recon. Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Bank Acc. Recon. Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Bank Acc. Recon. Template Name; Bank Acc. Recon. Template Name ≠ '' iken |
| `Acc. Receivables Category` | [`G/L Account Category`](#gl-account-category) | Entry No. ile eşleşir |
| `Acc. Payables Category` | [`G/L Account Category`](#gl-account-category) | Entry No. ile eşleşir |
| `Fin. Rep. Bal. Sheet Row` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |
| `Fin. Rep. Income Stmt. Row` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |
| `Fin. Rep. Cash Flow Stmt. Row` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |
| `Fin. Rep. Retained Earn. Row` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |
| `Fin. Rep. Bal. Sheet Column` | [`Column Layout Name`](#column-layout-name) | Name ile eşleşir |
| `Fin. Rep. Net Change Column` | [`Column Layout Name`](#column-layout-name) | Name ile eşleşir |
| `DefaultFinancialReportStatus` | [`Financial Report Status`](#financial-report-status) | Code ile eşleşir |
| `Dimension Code Cust. Contr.` | [`Dimension`](#dimension) | Code ile eşleşir |

## General Posting Setup

Genel muhasebe kayıt kurulumu: iş ve ürün grubuna göre satış, alış ve maliyet hesapları

> Tablo numarası 252. SQL adı: Business Central'da `[ŞİRKET ADI$General Posting Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$General Posting Setup]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Subscription Billing `$3099ffc7-4cf7-4df6-9b96-7e4bc2bb587c`.

**Birincil anahtar:** `Gen. Bus. Posting Group`, `Gen. Prod. Posting Group`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Gen. Bus. Posting Group` | Code | 20 | Genel iş muhasebe grubu | 1 |
| `Gen. Prod. Posting Group` | Code | 20 | Genel ürün muhasebe grubu | 2 |
| `Sales Account` | Code | 20 | Satış hesabı | 10 |
| `Sales Line Disc. Account` | Code | 20 | Satış satır iskontosu hesabı | 11 |
| `Sales Inv. Disc. Account` | Code | 20 | Satış fatura iskontosu hesabı | 12 |
| `Sales Pmt. Disc. Debit Acc.` | Code | 20 | Satış peşin iskontosu borç hesabı | 13 |
| `Purch. Account` | Code | 20 | Alış hesabı | 14 |
| `Purch. Line Disc. Account` | Code | 20 | Alış satır iskontosu hesabı | 15 |
| `Purch. Inv. Disc. Account` | Code | 20 | Alış fatura iskontosu hesabı | 16 |
| `Purch. Pmt. Disc. Credit Acc.` | Code | 20 | Alış peşin iskontosu alacak hesabı | 17 |
| `COGS Account` | Code | 20 | Satılan malın maliyeti hesabı | 18 |
| `Inventory Adjmt. Account` | Code | 20 | Stok düzeltme hesabı | 19 |
| `Sales Credit Memo Account` | Code | 20 | Satış alacak dekontu hesabı | 27 |
| `Purch. Credit Memo Account` | Code | 20 | Alış alacak dekontu hesabı | 28 |
| `Sales Pmt. Disc. Credit Acc.` | Code | 20 | Satış peşin iskontosu alacak hesabı | 30 |
| `Purch. Pmt. Disc. Debit Acc.` | Code | 20 | Alış peşin iskontosu borç hesabı | 31 |
| `Sales Pmt. Tol. Debit Acc.` | Code | 20 | Satış ödeme toleransı borç hesabı | 32 |
| `Sales Pmt. Tol. Credit Acc.` | Code | 20 | Satış ödeme toleransı alacak hesabı | 33 |
| `Purch. Pmt. Tol. Debit Acc.` | Code | 20 | Alış ödeme toleransı borç hesabı | 34 |
| `Purch. Pmt. Tol. Credit Acc.` | Code | 20 | Alış ödeme toleransı alacak hesabı | 35 |
| `Sales Prepayments Account` | Code | 20 | Satış ön ödeme (alınan avans) hesabı | 36 |
| `Purch. Prepayments Account` | Code | 20 | Alış ön ödeme (verilen avans) hesabı | 37 |
| `Description` | Text | 100 | Açıklama | 50 |
| `View All Accounts on Lookup` | Boolean |  | Aramada bütün hesapları göster | 51 |
| `Blocked` | Boolean |  | Bloke | 52 |
| `Purch. FA Disc. Account` | Code | 20 | Duran varlık alış iskontosu hesabı | 5600 |
| `Invt. Accrual Acc. (Interim)` | Code | 20 | Stok tahakkuku ara hesabı | 5801 |
| `COGS Account (Interim)` | Code | 20 | Satılan malın maliyeti ara hesabı | 5803 |
| `Direct Cost Non-Inv. App. Acc.` | Code | 20 | Stok dışı kalemde yüklenen doğrudan maliyet hesabı | 6000 |
| `Direct Cost Applied Account` | Code | 20 | Yüklenen doğrudan maliyet hesabı | 99000752 |
| `Overhead Applied Account` | Code | 20 | Yüklenen genel gider hesabı | 99000753 |
| `Purchase Variance Account` | Code | 20 | Alış fiyat farkı hesabı | 99000754 |
| `Cust. Sub. Contract Account` | Code | 20 | Müşteri abonelik sözleşmesi gelir hesabı; Subscription Billing eklentisi | 8051 |
| `Cust. Sub. Contr. Def Account` | Code | 20 | Müşteri abonelik sözleşmesi erteleme hesabı; Subscription Billing eklentisi | 8052 |
| `Vend. Sub. Contract Account` | Code | 20 | Satıcı abonelik sözleşmesi gider hesabı; Subscription Billing eklentisi | 8053 |
| `Vend. Sub. Contr. Def. Account` | Code | 20 | Satıcı abonelik sözleşmesi erteleme hesabı; Subscription Billing eklentisi | 8054 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Gen. Bus. Posting Group` | [`Gen. Business Posting Group`](#gen-business-posting-group) | Code ile eşleşir |
| `Gen. Prod. Posting Group` | [`Gen. Product Posting Group`](#gen-product-posting-group) | Code ile eşleşir |
| `Sales Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Sales Line Disc. Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Sales Inv. Disc. Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Sales Pmt. Disc. Debit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. Line Disc. Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. Inv. Disc. Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. Pmt. Disc. Credit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `COGS Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Inventory Adjmt. Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Sales Credit Memo Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. Credit Memo Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Sales Pmt. Disc. Credit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. Pmt. Disc. Debit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Sales Pmt. Tol. Debit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Sales Pmt. Tol. Credit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. Pmt. Tol. Debit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. Pmt. Tol. Credit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Sales Prepayments Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. Prepayments Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purch. FA Disc. Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Invt. Accrual Acc. (Interim)` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `COGS Account (Interim)` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Direct Cost Non-Inv. App. Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Direct Cost Applied Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Overhead Applied Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Purchase Variance Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Cust. Sub. Contract Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Cust. Sub. Contr. Def Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Vend. Sub. Contract Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Vend. Sub. Contr. Def. Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |

## Gen. Business Posting Group

Genel iş muhasebe grupları (kiminle: yurt içi, ihracat vb.)

> Tablo numarası 250. SQL adı: Business Central'da `[ŞİRKET ADI$Gen_ Business Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Gen_ Business Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Def. VAT Bus. Posting Group` | Code | 20 | Varsayılan KDV iş muhasebe grubu | 3 |
| `Auto Insert Default` | Boolean |  | KDV grubu kendiliğinden gelsin | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Def. VAT Bus. Posting Group` | [`VAT Business Posting Group`](17-kdv-vergi.md#vat-business-posting-group) | Code ile eşleşir |

## Gen. Product Posting Group

Genel ürün muhasebe grupları (ne: mal, hizmet vb.)

> Tablo numarası 251. SQL adı: Business Central'da `[ŞİRKET ADI$Gen_ Product Posting Group$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Gen_ Product Posting Group]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Def. VAT Prod. Posting Group` | Code | 20 | Varsayılan KDV ürün muhasebe grubu | 3 |
| `Auto Insert Default` | Boolean |  | KDV grubu kendiliğinden gelsin | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Def. VAT Prod. Posting Group` | [`VAT Product Posting Group`](17-kdv-vergi.md#vat-product-posting-group) | Code ile eşleşir |

## G/L Account Category

Ana hesap kategorileri ve alt kategorileri

> Tablo numarası 570. SQL adı: Business Central'da `[ŞİRKET ADI$G_L Account Category$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L Account Category]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Parent Entry No.` | Integer |  | Üst kaydın numarası | 2 |
| `Sibling Sequence No.` | Integer |  | Aynı düzeydeki sıra numarası | 3 |
| `Presentation Order` | Text | 100 | Gösterim sırası | 4 |
| `Indentation` | Integer |  | Girinti düzeyi | 5 |
| `Description` | Text | 80 | Açıklama | 6 |
| `Account Category` | Option |  | Hesap kategorisi (0 boş, 1 Varlıklar, 2 Yükümlülükler, 3 Özkaynaklar, 4 Gelirler, 5 Satılan malın maliyeti, 6 Giderler) | 7 |
| `Income/Balance` | Enum |  | Gelir tablosu ya da bilanço hesabı (0 Gelir tablosu, 1 Bilanço) | 8 |
| `Additional Report Definition` | Option |  | Ek rapor tanımı (0 boş, 1 İşletme faaliyetleri, 2 Yatırım faaliyetleri, 3 Finansman faaliyetleri, 4 Nakit hesapları, 5 Geçmiş yıl kârları, 6 Ortaklara dağıtım) | 9 |
| `System Generated` | Boolean |  | Sistem oluşturdu | 11 |
| `Has Children` | Boolean |  | Alt kaydı var; FlowField, SQL'de yok, kaynağı G/L Account Category | 12 |

## G/L Account Source Currency

Ana hesapların kaynak para birimi ayarları ve bakiyeleri

> Tablo numarası 589. SQL adı: Business Central'da `[ŞİRKET ADI$G_L Account Source Currency$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L Account Source Currency]`.

**Birincil anahtar:** `G/L Account No.`, `Currency Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 1 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 2 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 28 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 29 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 30 |
| `Balance at Date` | Decimal |  | Tarih itibarıyla bakiye; FlowField, SQL'de yok, kaynağı G/L Entry | 31 |
| `Source Currency Net Change` | Decimal |  | Dönem net değişimi, kaynak para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 75 |
| `Source Curr. Balance at Date` | Decimal |  | Tarih itibarıyla bakiye, kaynak para biriminde; FlowField, SQL'de yok, kaynağı G/L Entry | 76 |
| `Entries Exists` | Boolean |  | Hareketi var mı; FlowField, SQL'de yok, kaynağı G/L Entry | 77 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |

## G/L Budget Name

Muhasebe bütçesi başlıkları

> Tablo numarası 95. SQL adı: Business Central'da `[ŞİRKET ADI$G_L Budget Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L Budget Name]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Blocked` | Boolean |  | Bloke | 3 |
| `Budget Dimension 1 Code` | Code | 20 | 1. bütçe boyutu kodu | 4 |
| `Budget Dimension 2 Code` | Code | 20 | 2. bütçe boyutu kodu | 5 |
| `Budget Dimension 3 Code` | Code | 20 | 3. bütçe boyutu kodu | 6 |
| `Budget Dimension 4 Code` | Code | 20 | 4. bütçe boyutu kodu | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Budget Dimension 1 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Budget Dimension 2 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Budget Dimension 3 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Budget Dimension 4 Code` | [`Dimension`](#dimension) | Code ile eşleşir |

## G/L Budget Entry

Muhasebe bütçesi kayıtları

> Tablo numarası 96. SQL adı: Business Central'da `[ŞİRKET ADI$G_L Budget Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L Budget Entry]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Budget Name` | Code | 10 | Bütçe adı | 2 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 3 |
| `Date` | Date |  | Tarih | 4 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 5 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 6 |
| `Amount` | Decimal |  | Tutar | 7 |
| `Description` | Text | 100 | Açıklama | 9 |
| `Business Unit Code` | Code | 20 | İş birimi kodu | 10 |
| `User ID` | Code | 50 | Kullanıcı | 11 |
| `Budget Dimension 1 Code` | Code | 20 | 1. bütçe boyutu kodu | 12 |
| `Budget Dimension 2 Code` | Code | 20 | 2. bütçe boyutu kodu | 13 |
| `Budget Dimension 3 Code` | Code | 20 | 3. bütçe boyutu kodu | 14 |
| `Budget Dimension 4 Code` | Code | 20 | 4. bütçe boyutu kodu | 15 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 16 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Budget Name` | [`G/L Budget Name`](#gl-budget-name) | Name ile eşleşir |
| `G/L Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Accounting Period

Muhasebe dönemleri ve mali yıl başlangıçları

> Tablo numarası 50. SQL adı: Business Central'da `[ŞİRKET ADI$Accounting Period$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Accounting Period]`.

**Birincil anahtar:** `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Starting Date` | Date |  | Başlangıç tarihi | 1 |
| `Name` | Text | 10 | Ad | 2 |
| `New Fiscal Year` | Boolean |  | Mali yıl başı | 3 |
| `Closed` | Boolean |  | Kapandı | 4 |
| `Date Locked` | Boolean |  | Tarihi kilitli | 5 |
| `Average Cost Calc. Type` | Enum |  | Ortalama maliyet hesaplama türü (0 boş, 1 Stok, 2 Stok, lokasyon ve varyant) | 5804 |
| `Average Cost Period` | Enum |  | Ortalama maliyet dönemi (0 boş, 1 Gün, 2 Hafta, 3 Ay, 4 Çeyrek, 5 Yıl, 6 Muhasebe dönemi) | 5805 |

## Dimension

Boyut tanımları (departman, proje, bölge vb.)

> Tablo numarası 348. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 30 | Ad | 2 |
| `Code Caption` | Text | 80 | Kod alanının başlığı | 3 |
| `Filter Caption` | Text | 80 | Süzgeç alanının başlığı | 4 |
| `Description` | Text | 100 | Açıklama | 5 |
| `Blocked` | Boolean |  | Bloke | 6 |
| `Consolidation Code` | Code | 20 | Konsolidasyon kodu | 7 |
| `Map-to IC Dimension Code` | Code | 20 | Eşlenen şirketler arası boyut kodu | 8 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 8001 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Map-to IC Dimension Code` | [`IC Dimension`](19-sirketler-arasi.md#ic-dimension) | Code ile eşleşir |

## Dimension Value

Boyut değerleri

> Tablo numarası 349. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension Value$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension Value]`.

**Birincil anahtar:** `Dimension Code`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Dimension Code` | Code | 20 | Boyut kodu | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Name` | Text | 50 | Ad | 3 |
| `Dimension Value Type` | Option |  | Boyut değeri türü (0 Standart, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu) | 4 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 5 |
| `Blocked` | Boolean |  | Bloke | 6 |
| `Consolidation Code` | Code | 20 | Konsolidasyon kodu | 7 |
| `Indentation` | Integer |  | Girinti düzeyi | 8 |
| `Global Dimension No.` | Integer |  | Genel boyut sırası (1 ve 2 genel, 3-8 kısayol) | 9 |
| `Map-to IC Dimension Code` | Code | 20 | Eşlenen şirketler arası boyut kodu | 10 |
| `Map-to IC Dimension Value Code` | Code | 20 | Eşlenen şirketler arası boyut değeri kodu | 11 |
| `Dimension Value ID` | Integer |  | Boyut değeri numarası | 12 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 8001 |
| `Dimension Id` | Guid |  | Boyut kaydının SystemId değeri | 8002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Dimension Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Totaling` | [`Dimension Value`](#dimension-value) | Dimension Code ile eşleşir; Dimension Code = Dimension Code; Dimension Value Type = Total iken |
| `Map-to IC Dimension Value Code` | [`IC Dimension Value`](19-sirketler-arasi.md#ic-dimension-value) | Code ile eşleşir; Dimension Code = Map-to IC Dimension Code |
| `Dimension Id` | [`Dimension`](#dimension) | SystemId ile eşleşir |

## Dimension Set Entry

Boyut kümeleri: bir kayda bağlı bütün boyut ve değerleri

> Tablo numarası 480. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension Set Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension Set Entry]`.

> Kayıtlardaki `Dimension Set ID` bu tabloya bağlanır. İlk iki genel boyut ayrıca kaydın kendi alanlarında da durur.

**Birincil anahtar:** `Dimension Set ID`, `Dimension Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 1 |
| `Dimension Code` | Code | 20 | Boyut kodu | 2 |
| `Dimension Value Code` | Code | 20 | Boyut değeri kodu | 3 |
| `Dimension Value ID` | Integer |  | Boyut değeri numarası | 4 |
| `Dimension Name` | Text | 30 | Boyut adı; FlowField, SQL'de yok, kaynağı Dimension | 5 |
| `Dimension Value Name` | Text | 50 | Boyut değeri adı; FlowField, SQL'de yok, kaynağı Dimension Value | 6 |
| `Global Dimension No.` | Integer |  | Genel boyut sırası (1 ve 2 genel, 3-8 kısayol) | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Dimension Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension Value Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Dimension Code = Dimension Code |

## Dimension Set Tree Node

Boyut kümelerini bulmak için kullanılan ağaç

> Tablo numarası 481. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension Set Tree Node$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension Set Tree Node]`.

**Birincil anahtar:** `Parent Dimension Set ID`, `Dimension Value ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Parent Dimension Set ID` | Integer |  | Üst boyut kümesi numarası | 1 |
| `Dimension Value ID` | Integer |  | Boyut değeri numarası | 2 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 3 |
| `In Use` | Boolean |  | Kullanımda | 4 |

## Default Dimension

Kartlara (hesap, müşteri, stok vb.) bağlı varsayılan boyutlar

> Tablo numarası 352. SQL adı: Business Central'da `[ŞİRKET ADI$Default Dimension$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Default Dimension]`.

**Birincil anahtar:** `Table ID`, `No.`, `Dimension Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Dimension Code` | Code | 20 | Boyut kodu | 3 |
| `Dimension Value Code` | Code | 20 | Boyut değeri kodu | 4 |
| `Value Posting` | Enum |  | Boyut değeri zorunluluk kuralı (0 boş, 1 Kod zorunlu, 2 Aynı kod, 3 Kod girilemez) | 5 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 6 |
| `Multi Selection Action` | Option |  | Toplu seçim işlemi (0 boş, 1 Değiştir, 2 Silme) | 7 |
| `Parent Type` | Enum |  | Üst kayıt türü (0 boş, 1 Müşteri, 2 Stok, 3 Satıcı, 4 Çalışan) | 8 |
| `Allowed Values Filter` | Text | 250 | İzin verilen değerler süzgeci | 10 |
| `Dimension Value Name` | Text | 50 | Boyut değeri adı; FlowField, SQL'de yok, kaynağı Dimension Value | 20 |
| `ParentId` | Guid |  | Üst kaydın SystemId değeri | 8000 |
| `DimensionId` | Guid |  | Boyut kaydının SystemId değeri | 8001 |
| `DimensionValueId` | Guid |  | Boyut değeri kaydının SystemId değeri | 8002 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Dimension Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension Value Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Dimension Code = Dimension Code |
| `ParentId` | [`G/L Account`](#gl-account) | SystemId ile eşleşir; Table ID = 15 iken |
| `ParentId` | [`Customer`](02-musteri.md#customer) | SystemId ile eşleşir; Table ID = 18 iken |
| `ParentId` | [`Vendor`](03-satici.md#vendor) | SystemId ile eşleşir; Table ID = 23 iken |
| `ParentId` | [`Employee`](14-insan-kaynaklari.md#employee) | SystemId ile eşleşir; Table ID = 5200 iken |
| `DimensionId` | [`Dimension`](#dimension) | SystemId ile eşleşir |
| `DimensionValueId` | [`Dimension Value`](#dimension-value) | SystemId ile eşleşir |

## Default Dimension Priority

Varsayılan boyutların tablo bazında önceliği

> Tablo numarası 354. SQL adı: Business Central'da `[ŞİRKET ADI$Default Dimension Priority$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Default Dimension Priority]`.

**Birincil anahtar:** `Source Code`, `Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Source Code` | Code | 10 | Kaynak kodu | 1 |
| `Table ID` | Integer |  | Tablo numarası | 2 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 3 |
| `Priority` | Integer |  | Öncelik | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |

## Dimension Combination

Birlikte kullanılabilecek boyutlar

> Tablo numarası 350. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension Combination$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension Combination]`.

**Birincil anahtar:** `Dimension 1 Code`, `Dimension 2 Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Dimension 1 Code` | Code | 20 | 1. boyut kodu | 1 |
| `Dimension 2 Code` | Code | 20 | 2. boyut kodu | 2 |
| `Combination Restriction` | Option |  | Birleşim kısıtı (0 Sınırlı, 1 Bloke) | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Dimension 1 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension 2 Code` | [`Dimension`](#dimension) | Code ile eşleşir |

## Dimension Value Combination

Birlikte kullanılamayan boyut değerleri

> Tablo numarası 351. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension Value Combination$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension Value Combination]`.

**Birincil anahtar:** `Dimension 1 Code`, `Dimension 1 Value Code`, `Dimension 2 Code`, `Dimension 2 Value Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Dimension 1 Code` | Code | 20 | 1. boyut kodu | 1 |
| `Dimension 1 Value Code` | Code | 20 | 1. boyut değeri kodu | 2 |
| `Dimension 2 Code` | Code | 20 | 2. boyut kodu | 3 |
| `Dimension 2 Value Code` | Code | 20 | 2. boyut değeri kodu | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Dimension 1 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension 1 Value Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Dimension Code = Dimension 1 Code |
| `Dimension 2 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension 2 Value Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Dimension Code = Dimension 2 Code |

## Dimension Translation

Boyut adlarının çevirileri

> Tablo numarası 388. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension Translation$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension Translation]`.

**Birincil anahtar:** `Code`, `Language ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Language ID` | Integer |  | Dil numarası (Windows LCID; Türkçe 1055) | 2 |
| `Name` | Text | 30 | Ad | 3 |
| `Code Caption` | Text | 80 | Kod alanının başlığı | 4 |
| `Filter Caption` | Text | 80 | Süzgeç alanının başlığı | 5 |
| `Language Name` | Text | 80 | Dil adı; FlowField, SQL'de yok, kaynağı Windows Language | 6 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Code` | [`Dimension`](#dimension) | Code ile eşleşir |

## Currency

Para birimleri ve kur farkı hesapları

> Tablo numarası 4. SQL adı: Business Central'da `[ŞİRKET ADI$Currency$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Currency]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Last Date Modified` | Date |  | Son değişiklik tarihi | 2 |
| `Last Date Adjusted` | Date |  | Son kur değerleme tarihi | 3 |
| `ISO Code` | Code | 3 | ISO kodu | 4 |
| `ISO Numeric Code` | Code | 3 | ISO sayısal kodu | 5 |
| `Unrealized Gains Acc.` | Code | 20 | Gerçekleşmemiş kur kârı hesabı | 6 |
| `Realized Gains Acc.` | Code | 20 | Gerçekleşen kur kârı hesabı | 7 |
| `Unrealized Losses Acc.` | Code | 20 | Gerçekleşmemiş kur zararı hesabı | 8 |
| `Realized Losses Acc.` | Code | 20 | Gerçekleşen kur zararı hesabı | 9 |
| `Invoice Rounding Precision` | Decimal |  | Fatura yuvarlama hassasiyeti | 10 |
| `Invoice Rounding Type` | Option |  | Fatura yuvarlama türü (0 En yakın, 1 Yukarı, 2 Aşağı) | 12 |
| `Amount Rounding Precision` | Decimal |  | Tutar yuvarlama hassasiyeti | 13 |
| `Unit-Amount Rounding Precision` | Decimal |  | Birim tutar yuvarlama hassasiyeti | 14 |
| `Description` | Text | 30 | Açıklama | 15 |
| `Amount Decimal Places` | Text | 5 | Tutarların ondalık basamakları | 17 |
| `Unit-Amount Decimal Places` | Text | 5 | Birim tutarların ondalık basamakları | 18 |
| `Customer Filter` | Code | 20 | Müşteri süzgeci; FlowFilter, SQL'de yok | 19 |
| `Vendor Filter` | Code | 20 | Satıcı süzgeci; FlowFilter, SQL'de yok | 20 |
| `Global Dimension 1 Filter` | Code | 20 | 1. genel boyut süzgeci; FlowFilter, SQL'de yok | 21 |
| `Global Dimension 2 Filter` | Code | 20 | 2. genel boyut süzgeci; FlowFilter, SQL'de yok | 22 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 23 |
| `Cust. Ledg. Entries in Filter` | Boolean |  | Bu para biriminde müşteri hareketi var mı süzgeci; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 24 |
| `Customer Balance` | Decimal |  | Müşteri bakiyesi; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 25 |
| `Customer Outstanding Orders` | Decimal |  | Müşterilerin açık siparişleri; FlowField, SQL'de yok, kaynağı Sales Line | 26 |
| `Customer Shipped Not Invoiced` | Decimal |  | Müşterilere sevk edilip faturalanmayan; FlowField, SQL'de yok, kaynağı Sales Line | 27 |
| `Customer Balance Due` | Decimal |  | Müşterilerin vadesi gelen bakiyesi; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 28 |
| `Vendor Ledg. Entries in Filter` | Boolean |  | Bu para biriminde satıcı hareketi var mı süzgeci; FlowField, SQL'de yok, kaynağı Vendor Ledger Entry | 29 |
| `Vendor Balance` | Decimal |  | Satıcı bakiyesi; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 30 |
| `Vendor Outstanding Orders` | Decimal |  | Satıcılardaki açık siparişler; FlowField, SQL'de yok, kaynağı Purchase Line | 31 |
| `Vendor Amt. Rcd. Not Invoiced` | Decimal |  | Satıcılardan alınıp faturalanmayan; FlowField, SQL'de yok, kaynağı Purchase Line | 32 |
| `Vendor Balance Due` | Decimal |  | Satıcıların vadesi gelen bakiyesi; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 33 |
| `Customer Balance (LCY)` | Decimal |  | Müşteri bakiyesi, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 34 |
| `Vendor Balance (LCY)` | Decimal |  | Satıcı bakiyesi, yerel para biriminde; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 35 |
| `Realized G/L Gains Account` | Code | 20 | Gerçekleşen muhasebe kur kârı hesabı | 40 |
| `Realized G/L Losses Account` | Code | 20 | Gerçekleşen muhasebe kur zararı hesabı | 41 |
| `Appln. Rounding Precision` | Decimal |  | Kapama yuvarlama hassasiyeti | 44 |
| `EMU Currency` | Boolean |  | AB para birliği üyesi | 45 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 46 |
| `Residual Gains Account` | Code | 20 | Artık kur kârı hesabı | 47 |
| `Residual Losses Account` | Code | 20 | Artık kur zararı hesabı | 48 |
| `Conv. LCY Rndg. Debit Acc.` | Code | 20 | Yerel paraya çevirme yuvarlaması borç hesabı | 50 |
| `Conv. LCY Rndg. Credit Acc.` | Code | 20 | Yerel paraya çevirme yuvarlaması alacak hesabı | 51 |
| `Max. VAT Difference Allowed` | Decimal |  | İzin verilen en çok KDV farkı | 52 |
| `VAT Rounding Type` | Option |  | KDV yuvarlama türü (0 En yakın, 1 Yukarı, 2 Aşağı) | 53 |
| `Payment Tolerance %` | Decimal |  | Ödeme toleransı (%) | 54 |
| `Max. Payment Tolerance Amount` | Decimal |  | En çok ödeme toleransı tutarı | 55 |
| `Symbol` | Text | 10 | Simge | 56 |
| `Last Modified Date Time` | DateTime |  | Son değişiklik tarihi ve saati | 57 |
| `Currency Symbol Position` | Enum |  | Para birimi simgesinin yeri (0 Tutardan önce, 1 Tutardan sonra) | 166 |
| `Coupled to Dataverse` | Boolean |  | Dataverse ile eşlendi; FlowField, SQL'de yok, kaynağı CRM Integration Record | 721 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Unrealized Gains Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Realized Gains Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Unrealized Losses Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Realized Losses Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Realized G/L Gains Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Realized G/L Losses Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Residual Gains Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Residual Losses Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Conv. LCY Rndg. Debit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Conv. LCY Rndg. Credit Acc.` | [`G/L Account`](#gl-account) | No. ile eşleşir |

## Currency Exchange Rate

Döviz kurları

> Tablo numarası 330. SQL adı: Business Central'da `[ŞİRKET ADI$Currency Exchange Rate$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Currency Exchange Rate]`.

> 1 döviz = `Relational Exch. Rate Amount` / `Exchange Rate Amount` yerel para. Bir tarihin kuru, o tarihe kadarki en yeni satırdır.

**Birincil anahtar:** `Currency Code`, `Starting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 1 |
| `Starting Date` | Date |  | Başlangıç tarihi | 2 |
| `Exchange Rate Amount` | Decimal |  | Kur miktarı (yabancı para tarafı) | 3 |
| `Adjustment Exch. Rate Amount` | Decimal |  | Değerleme kuru miktarı (yabancı para tarafı) | 4 |
| `Relational Currency Code` | Code | 10 | İlişkili para birimi kodu (boş: yerel para birimi) | 5 |
| `Relational Exch. Rate Amount` | Decimal |  | İlişkili kur tutarı (yerel para tarafı) | 6 |
| `Fix Exchange Rate Amount` | Enum |  | Sabitlenen kur tarafı (0 Para birimi, 1 İlişkili para birimi, 2 İkisi) | 7 |
| `Relational Adjmt Exch Rate Amt` | Decimal |  | İlişkili değerleme kuru tutarı | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Relational Currency Code` | [`Currency`](#currency) | Code ile eşleşir |

## Currency Amount

Para birimi ve tarihe göre tutarlar

> Tablo numarası 264. SQL adı: Business Central'da `[ŞİRKET ADI$Currency Amount$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Currency Amount]`.

**Birincil anahtar:** `Currency Code`, `Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 1 |
| `Date` | Date |  | Tarih | 2 |
| `Amount` | Decimal |  | Tutar | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |

## Exch. Rate Adjmt. Reg.

Kur değerleme çalıştırmalarının özeti

> Tablo numarası 86. SQL adı: Business Central'da `[ŞİRKET ADI$Exch_ Rate Adjmt_ Reg_$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Exch_ Rate Adjmt_ Reg_]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Creation Date` | Date |  | Oluşturma tarihi | 2 |
| `Account Type` | Enum |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Çalışan) | 3 |
| `Posting Group` | Code | 20 | Muhasebe grubu | 4 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 5 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 6 |
| `Adjusted Base` | Decimal |  | Düzeltilen matrah | 7 |
| `Adjusted Base (LCY)` | Decimal |  | Düzeltilen matrah, yerel para biriminde | 8 |
| `Adjusted Amt. (LCY)` | Decimal |  | Düzeltme tutarı, yerel para biriminde | 9 |
| `Adjusted Base (Add.-Curr.)` | Decimal |  | Düzeltilen matrah, ek raporlama para biriminde | 10 |
| `Adjusted Amt. (Add.-Curr.)` | Decimal |  | Düzeltme tutarı, ek raporlama para biriminde | 11 |
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 14 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 15 |
| `Adjusted Customers` | Integer |  | Düzeltilen müşteri sayısı; FlowField, SQL'de yok, kaynağı Detailed Cust. Ledg. Entry | 21 |
| `Adjusted Vendors` | Integer |  | Düzeltilen satıcı sayısı; FlowField, SQL'de yok, kaynağı Detailed Vendor Ledg. Entry | 22 |
| `Adjustment Amount` | Decimal |  | Kur farkı tutarı; FlowField, SQL'de yok, kaynağı Exch. Rate Adjmt. Ledg. Entry | 23 |
| `Adjusted Employees` | Integer |  | Düzeltilen çalışan sayısı; FlowField, SQL'de yok, kaynağı Detailed Employee Ledger Entry | 24 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Posting Group` | [`Customer Posting Group`](02-musteri.md#customer-posting-group) | Code ile eşleşir; Account Type = Customer iken |
| `Posting Group` | [`Vendor Posting Group`](03-satici.md#vendor-posting-group) | Code ile eşleşir; Account Type = Vendor iken |
| `Posting Group` | [`Bank Account Posting Group`](04-banka-odeme.md#bank-account-posting-group) | Code ile eşleşir; Account Type = Bank Account iken |
| `Posting Group` | [`Employee Posting Group`](14-insan-kaynaklari.md#employee-posting-group) | Code ile eşleşir; Account Type = Employee iken |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |

## Exch. Rate Adjmt. Ledg. Entry

Kur değerleme hareketlerinin ayrıntısı

> Tablo numarası 186. SQL adı: Business Central'da `[ŞİRKET ADI$Exch_ Rate Adjmt_ Ledg_ Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Exch_ Rate Adjmt_ Ledg_ Entry]`.

**Birincil anahtar:** `Register No.`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Register No.` | Integer |  | Kayıt defteri numarası | 1 |
| `Entry No.` | Integer |  | Kayıt numarası | 2 |
| `Account No.` | Code | 20 | Hesap numarası | 3 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 4 |
| `Document Type` | Enum |  | Belge türü (0 boş, 1 Ödeme, 2 Fatura, 3 Alacak dekontu, 4 Gecikme faizi belgesi, 5 İhtar, 6 Geri ödeme) | 5 |
| `Document No.` | Code | 20 | Belge numarası | 6 |
| `Due Date` | Date |  | Vade tarihi | 8 |
| `Account Type` | Enum |  | Hesap türü (0 Ana hesap, 1 Müşteri, 2 Satıcı, 3 Banka hesabı, 4 Çalışan) | 9 |
| `Account Name` | Text | 100 | Hesap adı | 10 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Currency Factor` | Decimal |  | Kur çarpanı (döviz tutarı / yerel tutar) | 12 |
| `Base Amount` | Decimal |  | Matrah tutarı | 15 |
| `Base Amount (LCY)` | Decimal |  | Matrah tutarı, yerel para biriminde | 16 |
| `Adjustment Amount` | Decimal |  | Kur farkı tutarı | 17 |
| `Detailed Ledger Entry Type` | Enum |  | Ayrıntılı hareketin türü | 19 |
| `Detailed Ledger Entry No.` | Decimal |  | Ayrıntılı hareketin numarası | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account No.` | [`Customer`](02-musteri.md#customer) | No. ile eşleşir; Account Type = Customer iken |
| `Account No.` | [`Vendor`](03-satici.md#vendor) | No. ile eşleşir; Account Type = Vendor iken |
| `Account No.` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Account Type = Bank Account iken |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |

## Deferral Template

Gelir ve gider erteleme şablonları

> Tablo numarası 1700. SQL adı: Business Central'da `[ŞİRKET ADI$Deferral Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Deferral Template]`.

**Birincil anahtar:** `Deferral Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Deferral Account` | Code | 20 | Erteleme hesabı | 3 |
| `Deferral %` | Decimal |  | Ertelenen oran (%) | 4 |
| `Calc. Method` | Enum |  | Hesaplama yöntemi (0 Doğrusal, 1 Dönemlere eşit, 2 Dönemdeki güne göre, 3 Kullanıcı tanımlı) | 5 |
| `Start Date` | Enum |  | Başlangıç tarihi (0 Kayıt tarihi, 1 Dönem başı, 2 Dönem sonu, 3 Sonraki dönem başı, 4 Sonraki takvim yılı başı) | 6 |
| `No. of Periods` | Integer |  | Dönem sayısı | 7 |
| `Period Description` | Text | 100 | Dönem açıklaması | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Deferral Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |

## Deferral Header

Kaydedilmemiş belgelerin erteleme planı başlığı

> Tablo numarası 1701. SQL adı: Business Central'da `[ŞİRKET ADI$Deferral Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Deferral Header]`.

**Birincil anahtar:** `Deferral Doc. Type`, `Gen. Jnl. Template Name`, `Gen. Jnl. Batch Name`, `Document Type`, `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Ertelemenin belge türü (0 Alış, 1 Satış, 2 Genel muhasebe) | 1 |
| `Gen. Jnl. Template Name` | Code | 10 | Genel günlük şablonu adı | 2 |
| `Gen. Jnl. Batch Name` | Code | 10 | Genel günlük grubu adı | 3 |
| `Document Type` | Integer |  | Belge türü | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Line No.` | Integer |  | Satır numarası | 6 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 7 |
| `Amount to Defer` | Decimal |  | Ertelenecek tutar | 8 |
| `Amount to Defer (LCY)` | Decimal |  | Ertelenecek tutar, yerel para biriminde | 9 |
| `Calc. Method` | Enum |  | Hesaplama yöntemi (0 Doğrusal, 1 Dönemlere eşit, 2 Dönemdeki güne göre, 3 Kullanıcı tanımlı) | 10 |
| `Start Date` | Date |  | Başlangıç tarihi | 11 |
| `No. of Periods` | Integer |  | Dönem sayısı | 12 |
| `Schedule Description` | Text | 100 | Plan açıklaması | 13 |
| `Initial Amount to Defer` | Decimal |  | İlk ertelenecek tutar | 14 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 15 |
| `Schedule Line Total` | Decimal |  | Plan satırları toplamı; FlowField, SQL'de yok, kaynağı Deferral Line | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |

## Deferral Line

Kaydedilmemiş belgelerin erteleme planı satırları

> Tablo numarası 1702. SQL adı: Business Central'da `[ŞİRKET ADI$Deferral Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Deferral Line]`.

**Birincil anahtar:** `Deferral Doc. Type`, `Gen. Jnl. Template Name`, `Gen. Jnl. Batch Name`, `Document Type`, `Document No.`, `Line No.`, `Posting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Ertelemenin belge türü (0 Alış, 1 Satış, 2 Genel muhasebe) | 1 |
| `Gen. Jnl. Template Name` | Code | 10 | Genel günlük şablonu adı | 2 |
| `Gen. Jnl. Batch Name` | Code | 10 | Genel günlük grubu adı | 3 |
| `Document Type` | Integer |  | Belge türü | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Line No.` | Integer |  | Satır numarası | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Amount` | Decimal |  | Tutar | 9 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 10 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Deferral Doc. Type` | [`Deferral Header`](#deferral-header) | Deferral Doc. Type ile eşleşir |
| `Gen. Jnl. Template Name` | [`Deferral Header`](#deferral-header) | Gen. Jnl. Template Name ile eşleşir |
| `Gen. Jnl. Batch Name` | [`Deferral Header`](#deferral-header) | Gen. Jnl. Batch Name ile eşleşir |
| `Document Type` | [`Deferral Header`](#deferral-header) | Document Type ile eşleşir |
| `Document No.` | [`Deferral Header`](#deferral-header) | Document No. ile eşleşir |
| `Line No.` | [`Deferral Header`](#deferral-header) | Line No. ile eşleşir |

## Posted Deferral Header

Kaydedilmiş belgelerin erteleme planı başlığı

> Tablo numarası 1704. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Deferral Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Deferral Header]`.

**Birincil anahtar:** `Deferral Doc. Type`, `Gen. Jnl. Document No.`, `Account No.`, `Document Type`, `Document No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Ertelemenin belge türü (0 Alış, 1 Satış, 2 Genel muhasebe) | 1 |
| `Gen. Jnl. Document No.` | Code | 20 | Genel günlük belge numarası | 2 |
| `Account No.` | Code | 20 | Hesap numarası | 3 |
| `Document Type` | Integer |  | Belge türü | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Line No.` | Integer |  | Satır numarası | 6 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 7 |
| `Amount to Defer` | Decimal |  | Ertelenecek tutar | 8 |
| `Amount to Defer (LCY)` | Decimal |  | Ertelenecek tutar, yerel para biriminde | 9 |
| `Calc. Method` | Enum |  | Hesaplama yöntemi (0 Doğrusal, 1 Dönemlere eşit, 2 Dönemdeki güne göre, 3 Kullanıcı tanımlı) | 10 |
| `Start Date` | Date |  | Başlangıç tarihi | 11 |
| `No. of Periods` | Integer |  | Dönem sayısı | 12 |
| `Schedule Description` | Text | 100 | Plan açıklaması | 13 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 15 |
| `Deferral Account` | Code | 20 | Erteleme hesabı | 16 |
| `CustVendorNo` | Code | 20 | Müşteri veya satıcı numarası | 17 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 18 |
| `Entry No.` | Integer |  | Kayıt numarası | 19 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Deferral Code` | [`Deferral Template`](#deferral-template) | Deferral Code ile eşleşir |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Deferral Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |

## Posted Deferral Line

Kaydedilmiş belgelerin erteleme planı satırları

> Tablo numarası 1705. SQL adı: Business Central'da `[ŞİRKET ADI$Posted Deferral Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Posted Deferral Line]`.

**Birincil anahtar:** `Deferral Doc. Type`, `Gen. Jnl. Document No.`, `Account No.`, `Document Type`, `Document No.`, `Line No.`, `Posting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Ertelemenin belge türü (0 Alış, 1 Satış, 2 Genel muhasebe) | 1 |
| `Gen. Jnl. Document No.` | Code | 20 | Genel günlük belge numarası | 2 |
| `Account No.` | Code | 20 | Hesap numarası | 3 |
| `Document Type` | Integer |  | Belge türü | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Line No.` | Integer |  | Satır numarası | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Amount` | Decimal |  | Tutar | 9 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 10 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Deferral Account` | Code | 20 | Erteleme hesabı | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Deferral Doc. Type` | [`Posted Deferral Header`](#posted-deferral-header) | Deferral Doc. Type ile eşleşir |
| `Gen. Jnl. Document No.` | [`Posted Deferral Header`](#posted-deferral-header) | Gen. Jnl. Document No. ile eşleşir |
| `Account No.` | [`Posted Deferral Header`](#posted-deferral-header) | Account No. ile eşleşir |
| `Document Type` | [`Posted Deferral Header`](#posted-deferral-header) | Document Type ile eşleşir |
| `Document No.` | [`Posted Deferral Header`](#posted-deferral-header) | Document No. ile eşleşir |
| `Line No.` | [`Posted Deferral Header`](#posted-deferral-header) | Line No. ile eşleşir |
| `Deferral Account` | [`G/L Account`](#gl-account) | No. ile eşleşir |

## Alloc. Account Distribution

Dağıtım hesabının pay satırları

> Tablo numarası 2671. SQL adı: Business Central'da `[ŞİRKET ADI$Alloc_ Account Distribution$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Alloc_ Account Distribution]`.

**Birincil anahtar:** `Allocation Account No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Allocation Account No.` | Code | 20 | Dağıtım hesabı numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Account Type` | Option |  | Hesap türü (0 boş, 1 Değişken) | 4 |
| `Share` | Decimal |  | Pay | 6 |
| `Percent` | Decimal |  | Yüzde | 7 |
| `Share Updated at` | DateTime |  | Payın güncellenme zamanı | 8 |
| `Destination Account Type` | Enum |  | Hedef hesap türü (0 Ana hesap, 1 Banka hesabı, 2 Üst kayıttan) | 9 |
| `Destination Account Number` | Code | 20 | Hedef hesap numarası | 10 |
| `Breakdown Account Type` | Enum |  | Dağıtım ölçütü hesap türü (0 Ana hesap, 1 Banka hesabı, 2632 İstatistik hesabı) | 19 |
| `Breakdown Account Number` | Code | 20 | Dağıtım ölçütü hesap numarası | 20 |
| `Calculation Period` | Enum |  | Hesaplama dönemi (0 Tarih itibarıyla bakiye, 1 Mali yıl, 2 Hafta, 3 Geçen hafta, 4 Ay, 5 Geçen ay, 6 Çeyrek, 7 Geçen çeyrek, 8 Yıl, 9 Geçen yıl, 10 Geçen yılın aynı ayı, 11 Dönem, 12 Geçen dönem, 13 Geçen yılın aynı dönemi, 14 Geçen mali yıl) | 21 |
| `Dimension 1 Filter` | Text | 1024 | 1. boyut süzgeci | 23 |
| `Dimension 2 Filter` | Text | 1024 | 2. boyut süzgeci | 24 |
| `Dimension 3 Filter` | Text | 1024 | 3. boyut süzgeci | 25 |
| `Dimension 4 Filter` | Text | 1024 | 4. boyut süzgeci | 26 |
| `Dimension 5 Filter` | Text | 1024 | 5. boyut süzgeci | 27 |
| `Dimension 6 Filter` | Text | 1024 | 6. boyut süzgeci | 28 |
| `Dimension 7 Filter` | Text | 1024 | 7. boyut süzgeci | 29 |
| `Dimension 8 Filter` | Text | 1024 | 8. boyut süzgeci | 30 |
| `Business Unit Code Filter` | Text | 1024 | İş birimi kodu süzgeci | 35 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 37 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 38 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Destination Account Number` | [`G/L Account`](#gl-account) | No. ile eşleşir; Destination Account Type = G/L Account iken |
| `Destination Account Number` | [`Bank Account`](04-banka-odeme.md#bank-account) | No. ile eşleşir; Destination Account Type = Bank Account iken |
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Alloc. Acc. Manual Override

Belgede elle değiştirilen dağıtım payları

> Tablo numarası 2673. SQL adı: Business Central'da `[ŞİRKET ADI$Alloc_ Acc_ Manual Override$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Alloc_ Acc_ Manual Override]`.

**Birincil anahtar:** `Parent Table Id`, `Parent System Id`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Parent Table Id` | Integer |  | Üst kaydın tablo numarası | 1 |
| `Parent System Id` | Guid |  | Üst kaydın SystemId değeri | 2 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Destination Account Type` | Enum |  | Hedef hesap türü (0 Ana hesap, 1 Banka hesabı, 2 Üst kayıttan) | 5 |
| `Destination Account Number` | Code | 20 | Hedef hesap numarası | 6 |
| `Amount` | Decimal |  | Tutar | 8 |
| `Allocation Account No.` | Code | 20 | Dağıtım hesabı numarası | 9 |
| `Percentage` | Decimal |  | Yüzde | 15 |
| `Quantity` | Decimal |  | Miktar | 20 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 37 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 38 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Global Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Global Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Dimension Set ID ile eşleşir |

## Analysis View

Boyut analizi görünümleri

> Tablo numarası 363. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis View$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis View]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Statistical Accounts `$ea130081-c669-460f-a5f4-5dde14f03131`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Account Source` | Enum |  | Hesap kaynağı (0 Ana hesap, 1 Nakit akışı hesabı, 2630 İstatistik hesabı, 6210 Sürdürülebilirlik hesabı) | 3 |
| `Last Entry No.` | Integer |  | Son işlenen kayıt numarası | 4 |
| `Last Budget Entry No.` | Integer |  | Son işlenen bütçe kaydı numarası | 5 |
| `Last Date Updated` | Date |  | Son güncelleme tarihi | 6 |
| `Update on Posting` | Boolean |  | Kayıt sırasında güncelle | 7 |
| `Blocked` | Boolean |  | Bloke | 8 |
| `Account Filter` | Code | 250 | Hesap süzgeci | 9 |
| `Business Unit Filter` | Code | 250 | İş birimi süzgeci | 10 |
| `Starting Date` | Date |  | Başlangıç tarihi | 11 |
| `Date Compression` | Option |  | Tarih sıkıştırma dönemi (0 Yok, 1 Gün, 2 Hafta, 3 Ay, 4 Çeyrek, 5 Yıl, 6 Dönem) | 12 |
| `Dimension 1 Code` | Code | 20 | 1. boyut kodu | 13 |
| `Dimension 2 Code` | Code | 20 | 2. boyut kodu | 14 |
| `Dimension 3 Code` | Code | 20 | 3. boyut kodu | 15 |
| `Dimension 4 Code` | Code | 20 | 4. boyut kodu | 16 |
| `Include Budgets` | Boolean |  | Bütçeleri içer | 17 |
| `Refresh When Unblocked` | Boolean |  | Bloke kalkınca yenile | 18 |
| `Reset Needed` | Boolean |  | Sıfırlama gerekli | 19 |
| `Statistical Account Filter` | Code | 250 | İstatistik hesabı süzgeci; Statistical Accounts eklentisi | 2625 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account Filter` | [`G/L Account`](#gl-account) | No. ile eşleşir; Account Source = G/L Account iken |
| `Account Filter` | [`Cash Flow Account`](18-maliyet-nakit.md#cash-flow-account) | No. ile eşleşir; Account Source = Cash Flow Account iken |
| `Business Unit Filter` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |
| `Dimension 1 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension 2 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension 3 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension 4 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Statistical Account Filter` | [`Statistical Account`](29-diger-eklentiler.md#statistical-account) | No. ile eşleşir |

## Analysis View Entry

Boyut analizi için özetlenen muhasebe kayıtları

> Tablo numarası 365. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis View Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis View Entry]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Sustainability `$b3780cd9-f8f8-4a83-a4d5-0c2ad87b28af`.

**Birincil anahtar:** `Analysis View Code`, `Account No.`, `Account Source`, `Dimension 1 Value Code`, `Dimension 2 Value Code`, `Dimension 3 Value Code`, `Dimension 4 Value Code`, `Business Unit Code`, `Posting Date`, `Entry No.`, `Cash Flow Forecast No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis View Code` | Code | 10 | Analiz görünümü kodu | 1 |
| `Business Unit Code` | Code | 20 | İş birimi kodu | 2 |
| `Account No.` | Code | 20 | Hesap numarası | 3 |
| `Dimension 1 Value Code` | Code | 20 | 1. boyut değeri kodu | 4 |
| `Dimension 2 Value Code` | Code | 20 | 2. boyut değeri kodu | 5 |
| `Dimension 3 Value Code` | Code | 20 | 3. boyut değeri kodu | 6 |
| `Dimension 4 Value Code` | Code | 20 | 4. boyut değeri kodu | 7 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 8 |
| `Entry No.` | Integer |  | Kayıt numarası | 9 |
| `Amount` | Decimal |  | Tutar | 10 |
| `Debit Amount` | Decimal |  | Borç tutarı | 11 |
| `Credit Amount` | Decimal |  | Alacak tutarı | 12 |
| `Add.-Curr. Amount` | Decimal |  | Tutar, ek raporlama para biriminde | 13 |
| `Add.-Curr. Debit Amount` | Decimal |  | Borç tutarı, ek raporlama para biriminde | 14 |
| `Add.-Curr. Credit Amount` | Decimal |  | Alacak tutarı, ek raporlama para biriminde | 15 |
| `Account Source` | Enum |  | Hesap kaynağı (0 Ana hesap, 1 Nakit akışı hesabı, 2630 İstatistik hesabı, 6210 Sürdürülebilirlik hesabı) | 16 |
| `Cash Flow Forecast No.` | Code | 20 | Nakit akışı tahmini numarası | 17 |
| `Emission CO2` | Decimal |  | CO2 emisyonu; Sustainability eklentisi | 6210 |
| `Emission CH4` | Decimal |  | CH4 emisyonu; Sustainability eklentisi | 6211 |
| `Emission N2O` | Decimal |  | N2O emisyonu; Sustainability eklentisi | 6212 |
| `CO2e Emission` | Decimal |  | CO2 eşdeğeri emisyon; Sustainability eklentisi | 6213 |
| `Carbon Fee` | Decimal |  | Karbon ücreti; Sustainability eklentisi | 6214 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis View Code` | [`Analysis View`](#analysis-view) | Code ile eşleşir; Account Source = Account Source |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |
| `Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir; Account Source = G/L Account iken |
| `Account No.` | [`Cash Flow Account`](18-maliyet-nakit.md#cash-flow-account) | No. ile eşleşir; Account Source = Cash Flow Account iken |
| `Cash Flow Forecast No.` | [`Cash Flow Forecast`](18-maliyet-nakit.md#cash-flow-forecast) | No. ile eşleşir |

## Analysis View Budget Entry

Boyut analizi için özetlenen bütçe kayıtları

> Tablo numarası 366. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis View Budget Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis View Budget Entry]`.

**Birincil anahtar:** `Analysis View Code`, `Budget Name`, `G/L Account No.`, `Dimension 1 Value Code`, `Dimension 2 Value Code`, `Dimension 3 Value Code`, `Dimension 4 Value Code`, `Business Unit Code`, `Posting Date`, `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis View Code` | Code | 10 | Analiz görünümü kodu | 1 |
| `Budget Name` | Code | 10 | Bütçe adı | 2 |
| `Business Unit Code` | Code | 20 | İş birimi kodu | 3 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 4 |
| `Dimension 1 Value Code` | Code | 20 | 1. boyut değeri kodu | 5 |
| `Dimension 2 Value Code` | Code | 20 | 2. boyut değeri kodu | 6 |
| `Dimension 3 Value Code` | Code | 20 | 3. boyut değeri kodu | 7 |
| `Dimension 4 Value Code` | Code | 20 | 4. boyut değeri kodu | 8 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 9 |
| `Entry No.` | Integer |  | Kayıt numarası | 10 |
| `Amount` | Decimal |  | Tutar | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis View Code` | [`Analysis View`](#analysis-view) | Code ile eşleşir |
| `Budget Name` | [`G/L Budget Name`](#gl-budget-name) | Name ile eşleşir |
| `Business Unit Code` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |
| `G/L Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir |

## Analysis View Filter

Analiz görünümünün boyut süzgeçleri

> Tablo numarası 364. SQL adı: Business Central'da `[ŞİRKET ADI$Analysis View Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Analysis View Filter]`.

**Birincil anahtar:** `Analysis View Code`, `Dimension Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Analysis View Code` | Code | 10 | Analiz görünümü kodu | 1 |
| `Dimension Code` | Code | 20 | Boyut kodu | 2 |
| `Dimension Value Filter` | Code | 250 | Boyut değeri süzgeci (alan, saklanır) | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis View Code` | [`Analysis View`](#analysis-view) | Code ile eşleşir |
| `Dimension Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension Value Filter` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Dimension Code = Dimension Code |

## Acc. Schedule Name

Mali rapor satır tanımı başlığı (eski adı: hesap planlaması)

> Tablo numarası 84. SQL adı: Business Central'da `[ŞİRKET ADI$Acc_ Schedule Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Acc_ Schedule Name]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Analysis View Name` | Code | 10 | Analiz görünümü adı | 4 |
| `Internal Description` | Text | 500 | İç açıklama | 5 |
| `Status` | Code | 10 | Durum | 6 |
| `Status Blocked` | Boolean |  | Durum nedeniyle bloke; FlowField, SQL'de yok, kaynağı Financial Report Status | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis View Name` | [`Analysis View`](#analysis-view) | Code ile eşleşir |
| `Status` | [`Financial Report Status`](#financial-report-status) | Code ile eşleşir |

## Acc. Schedule Line

Mali rapor satır tanımının satırları

> Tablo numarası 85. SQL adı: Business Central'da `[ŞİRKET ADI$Acc_ Schedule Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Acc_ Schedule Line]`.

**Birincil anahtar:** `Schedule Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Schedule Name` | Code | 10 | Satır tanımı adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Row No.` | Code | 10 | Satırın raporda görünen numarası | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Totaling` | Text | 250 | Toplanacak hesap aralığı | 5 |
| `Totaling Type` | Enum |  | Toplama türü (0 Kayıt hesapları, 1 Toplam hesapları, 2 Formül, 5 Yüzde matrahını belirle, 6 Maliyet türü, 7 Maliyet türü toplamı, 8 Nakit akışı kayıt hesapları, 9 Nakit akışı toplam hesapları, 10 Hesap kategorisi, 2620 İstatistik hesabı, 6210 Sürdürülebilirlik hesapları) | 6 |
| `New Page` | Boolean |  | Raporda yeni sayfadan başla | 7 |
| `Indentation` | Integer |  | Girinti düzeyi | 8 |
| `Date Filter` | Date |  | Tarih süzgeci; FlowFilter, SQL'de yok | 11 |
| `Dimension 1 Filter` | Code | 20 | 1. boyut süzgeci; FlowFilter, SQL'de yok | 12 |
| `Dimension 2 Filter` | Code | 20 | 2. boyut süzgeci; FlowFilter, SQL'de yok | 13 |
| `G/L Budget Filter` | Code | 10 | Muhasebe bütçesi süzgeci; FlowFilter, SQL'de yok | 14 |
| `Business Unit Filter` | Code | 20 | İş birimi süzgeci; FlowFilter, SQL'de yok | 15 |
| `Show` | Enum |  | Gösterim koşulu (0 Evet, 1 Hayır, 2 Sıfırdan farklı sütun varsa, 3 Bakiye artıysa, 4 Bakiye eksiyse) | 16 |
| `Dimension 3 Filter` | Code | 20 | 3. boyut süzgeci; FlowFilter, SQL'de yok | 17 |
| `Dimension 4 Filter` | Code | 20 | 4. boyut süzgeci; FlowFilter, SQL'de yok | 18 |
| `Dimension 1 Totaling` | Text | 250 | 1. boyut toplamı | 19 |
| `Dimension 2 Totaling` | Text | 250 | 2. boyut toplamı | 20 |
| `Dimension 3 Totaling` | Text | 250 | 3. boyut toplamı | 21 |
| `Dimension 4 Totaling` | Text | 250 | 4. boyut toplamı | 22 |
| `Bold` | Boolean |  | Kalın | 23 |
| `Italic` | Boolean |  | İtalik | 24 |
| `Underline` | Boolean |  | Altı çizili | 25 |
| `Show Opposite Sign` | Boolean |  | Ters işaretle göster | 26 |
| `Row Type` | Option |  | Satır türü (0 Net değişim, 1 Tarih itibarıyla bakiye, 2 Açılış bakiyesi) | 27 |
| `Amount Type` | Enum |  | Tutar türü (0 Net tutar, 1 Borç tutarı, 2 Alacak tutarı, 6210 Karbon ücreti, 6211 CO2 eşdeğeri) | 28 |
| `Double Underline` | Boolean |  | Çift altı çizili | 30 |
| `Hide Currency Symbol` | Boolean |  | Para birimi simgesini gizle | 40 |
| `Dimension 5 Filter` | Text | 250 | 5. boyut süzgeci; FlowFilter, SQL'de yok | 41 |
| `Dimension 6 Filter` | Text | 250 | 6. boyut süzgeci; FlowFilter, SQL'de yok | 42 |
| `Dimension 7 Filter` | Text | 250 | 7. boyut süzgeci; FlowFilter, SQL'de yok | 43 |
| `Dimension 8 Filter` | Text | 250 | 8. boyut süzgeci; FlowFilter, SQL'de yok | 45 |
| `Internal Description` | Text | 500 | İç açıklama | 46 |
| `Cash Flow Forecast Filter` | Code | 20 | Nakit akışı tahmini süzgeci; FlowFilter, SQL'de yok | 840 |
| `Cost Center Filter` | Code | 20 | Maliyet merkezi süzgeci; FlowFilter, SQL'de yok | 1100 |
| `Cost Object Filter` | Code | 20 | Maliyet nesnesi süzgeci; FlowFilter, SQL'de yok | 1101 |
| `Cost Center Totaling` | Text | 80 | Maliyet merkezi toplamı | 1102 |
| `Cost Object Totaling` | Text | 80 | Maliyet nesnesi toplamı | 1103 |
| `Cost Budget Filter` | Code | 10 | Maliyet bütçesi süzgeci; FlowFilter, SQL'de yok | 1104 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Schedule Name` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |
| `Totaling` | [`G/L Account`](#gl-account) | No. ile eşleşir; Totaling Type = Posting Accounts iken |
| `Totaling` | [`G/L Account Category`](#gl-account-category) | Entry No. ile eşleşir; Totaling Type = Account Category iken |
| `Totaling` | [`Cash Flow Account`](18-maliyet-nakit.md#cash-flow-account) | No. ile eşleşir; Totaling Type = Cash Flow Entry Accounts iken |
| `Totaling` | [`Cost Type`](18-maliyet-nakit.md#cost-type) | No. ile eşleşir; Totaling Type = Cost Type iken |

## Column Layout Name

Mali rapor sütun tanımı başlığı

> Tablo numarası 333. SQL adı: Business Central'da `[ŞİRKET ADI$Column Layout Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Column Layout Name]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 80 | Açıklama | 2 |
| `Analysis View Name` | Code | 10 | Analiz görünümü adı | 4 |
| `Internal Description` | Text | 500 | İç açıklama | 5 |
| `Status` | Code | 10 | Durum | 6 |
| `Status Blocked` | Boolean |  | Durum nedeniyle bloke; FlowField, SQL'de yok, kaynağı Financial Report Status | 7 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis View Name` | [`Analysis View`](#analysis-view) | Code ile eşleşir |
| `Status` | [`Financial Report Status`](#financial-report-status) | Code ile eşleşir |

## Column Layout

Mali rapor sütun tanımının sütunları

> Tablo numarası 334. SQL adı: Business Central'da `[ŞİRKET ADI$Column Layout$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Column Layout]`.

**Birincil anahtar:** `Column Layout Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Column Layout Name` | Code | 10 | Sütun tanımı adı | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Column No.` | Code | 10 | Sütun numarası | 3 |
| `Column Header` | Text | 30 | Sütun başlığı | 4 |
| `Column Type` | Enum |  | Sütun türü (0 Formül, 1 Net değişim, 2 Tarih itibarıyla bakiye, 3 Açılış bakiyesi, 4 Yıl başından bugüne, 5 Mali yılın kalanı, 6 Bütün mali yıl, 7 Ay başından bugüne) | 5 |
| `Ledger Entry Type` | Enum |  | Hareket kaynağı (0 Hareketler, 1 Bütçe kayıtları) | 6 |
| `Amount Type` | Enum |  | Tutar türü (0 Net tutar, 1 Borç tutarı, 2 Alacak tutarı, 6210 Karbon ücreti, 6211 CO2 eşdeğeri) | 7 |
| `Formula` | Code | 80 | Formül | 8 |
| `Comparison Date Formula` | DateFormula |  | Karşılaştırma tarihi formülü | 9 |
| `Show Opposite Sign` | Boolean |  | Ters işaretle göster | 10 |
| `Show` | Enum |  | Gösterim koşulu (0 Her zaman, 1 Hiçbir zaman, 2 Artıysa, 3 Eksiyse) | 11 |
| `Rounding Factor` | Enum |  | Yuvarlama katsayısı | 12 |
| `Show Indented Lines` | Option |  | Girintili satırları göster (0 Hepsi, 1 Yalnızca girintili, 2 Yalnızca girintisiz) | 13 |
| `Comparison Period Formula` | Code | 20 | Karşılaştırma dönemi formülü | 14 |
| `Business Unit Totaling` | Text | 80 | İş birimi toplamı | 15 |
| `Dimension 1 Totaling` | Text | 80 | 1. boyut toplamı | 16 |
| `Dimension 2 Totaling` | Text | 80 | 2. boyut toplamı | 17 |
| `Dimension 3 Totaling` | Text | 80 | 3. boyut toplamı | 18 |
| `Dimension 4 Totaling` | Text | 80 | 4. boyut toplamı | 19 |
| `Cost Center Totaling` | Text | 80 | Maliyet merkezi toplamı | 20 |
| `Cost Object Totaling` | Text | 80 | Maliyet nesnesi toplamı | 21 |
| `Comparison Period Formula LCID` | Integer |  | Dönem formülünün yazıldığı dil (LCID) | 30 |
| `Budget Name` | Code | 10 | Bütçe adı | 35 |
| `Hide Currency Symbol` | Boolean |  | Para birimi simgesini gizle | 40 |
| `Include Date In Header` | Enum |  | Sütun başlığına tarihi ekle (0 Boş, 1 Haftanın günü, 2 Hafta, 3 Ay, 4 Ay ve yıl, 5 Çeyrek, 6 Çeyrek ve yıl, 7 Yıl, 10 Tam tarih) | 41 |
| `G/L Account Totaling` | Text | 250 | Ana hesap toplamı | 42 |
| `Show in ACY` | Boolean |  | Ek raporlama para biriminde göster | 43 |
| `Internal Description` | Text | 500 | İç açıklama | 44 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Column Layout Name` | [`Column Layout Name`](#column-layout-name) | Name ile eşleşir |
| `Business Unit Totaling` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |
| `Budget Name` | [`G/L Budget Name`](#gl-budget-name) | Name ile eşleşir |

## Financial Report

Mali rapor tanımları (satır ve sütun tanımlarını birleştirir)

> Tablo numarası 88. SQL adı: Business Central'da `[ŞİRKET ADI$Financial Report$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Financial Report]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 2 |
| `UseAmountsInAddCurrency` | Boolean |  | Tutarları ek raporlama para biriminde göster | 3 |
| `PeriodType` | Enum |  | Dönem türü (0 Gün, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl, 5 Muhasebe dönemi); kaldırılacak | 4 |
| `ShowLinesWithShowNo` | Boolean |  | Gösterme seçeneği Hayır olan satırları da göster | 5 |
| `Dim1Filter` | Text | 2048 | 1. boyut süzgeci | 6 |
| `Dim2Filter` | Text | 2048 | 2. boyut süzgeci | 7 |
| `Dim3Filter` | Text | 2048 | 3. boyut süzgeci | 8 |
| `Dim4Filter` | Text | 2048 | 4. boyut süzgeci | 9 |
| `CostCenterFilter` | Text | 2048 | Maliyet merkezi süzgeci | 10 |
| `CostObjectFilter` | Text | 2048 | Maliyet nesnesi süzgeci | 11 |
| `CashFlowFilter` | Text | 2048 | Nakit akışı süzgeci | 12 |
| `GLBudgetFilter` | Text | 2048 | Muhasebe bütçesi süzgeci | 13 |
| `CostBudgetFilter` | Text | 2048 | Maliyet bütçesi süzgeci | 14 |
| `DateFilter` | Text | 2048 | Tarih süzgeci (saklanır) | 15 |
| `Excel Template Code` | Code | 50 | Excel şablonu kodu | 16 |
| `NegativeAmountFormat` | Enum |  | Eksi tutar gösterimi (0 Eksi işareti, 1 Parantez); kaldırılacak | 17 |
| `PeriodTypeDefault` | Enum |  | Varsayılan dönem türünü kullan (0 Gün, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl, 5 Muhasebe dönemi, 99 Varsayılan) | 18 |
| `NegativeAmountFormatDefault` | Enum |  | Varsayılan eksi tutar gösterimini kullan (0 Eksi işareti, 1 Parantez, 100 Varsayılan) | 19 |
| `Description` | Text | 80 | Açıklama | 50 |
| `Financial Report Row Group` | Code | 10 | Mali raporun satır grubu | 51 |
| `Financial Report Column Group` | Code | 10 | Mali raporun sütun grubu | 52 |
| `Internal Description` | Text | 500 | İç açıklama | 53 |
| `Introductory Paragraph` | Blob |  | Giriş metni | 54 |
| `Closing Paragraph` | Blob |  | Kapanış metni | 55 |
| `StartDateFilterFormula` | DateFormula |  | Başlangıç tarihi formülü | 56 |
| `EndDateFilterFormula` | DateFormula |  | Bitiş tarihi formülü | 57 |
| `DateFilterPeriodFormula` | Code | 20 | Dönem formülü | 58 |
| `DateFilterPeriodFormulaLID` | Integer |  | Dönem formülünün yazıldığı dil (LCID) | 59 |
| `LogoPositionDefault` | Enum |  | Varsayılan logo yerini kullan (0 Logo yok, 1 Sol, 2 Orta, 3 Sağ, 100 Varsayılan) | 60 |
| `DimPerspective` | Code | 10 | Boyut perspektifi | 61 |
| `Last Run by User` | DateTime |  | Son çalıştırma zamanı (bütün kullanıcılar); FlowField, SQL'de yok, kaynağı Financial Report Audit Log; kaldırılacak | 62 |
| `CategoryCode` | Code | 20 | Rapor kategorisi kodu | 63 |
| `Status` | Code | 10 | Durum | 64 |
| `Status Blocked` | Boolean |  | Durum nedeniyle bloke; FlowField, SQL'de yok, kaynağı Financial Report Status | 65 |
| `Last Run by Current User` | DateTime |  | Geçerli kullanıcının son çalıştırması; FlowField, SQL'de yok, kaynağı Financial Report Audit Log | 66 |
| `User Security ID Filter` | Guid |  | Kullanıcının güvenlik numarası (GUID) süzgeci; FlowFilter, SQL'de yok | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Excel Template Code` | [`Fin. Report Excel Template`](#fin-report-excel-template) | Code ile eşleşir; Financial Report Name = Name |
| `Financial Report Row Group` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |
| `Financial Report Column Group` | [`Column Layout Name`](#column-layout-name) | Name ile eşleşir |
| `DimPerspective` | [`Dimension Perspective Name`](#dimension-perspective-name) | Name ile eşleşir |
| `CategoryCode` | [`Financial Report Category`](#financial-report-category) | Code ile eşleşir |
| `Status` | [`Financial Report Status`](#financial-report-status) | Code ile eşleşir |

## G/L Transaction

Muhasebe işlemlerinin (fişlerin) özeti ve oluşan hareket sayıları

> Tablo numarası 57. SQL adı: Business Central'da `[ŞİRKET ADI$G_L Transaction$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$G_L Transaction]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `G/L Register No.` | Integer |  | Genel muhasebe kayıt defteri numarası | 2 |
| `No. of G/L Entries` | Integer |  | Muhasebe kaydı sayısı; FlowField, SQL'de yok, kaynağı G/L Entry | 5 |
| `No. of VAT Entries` | Integer |  | KDV hareketi sayısı; FlowField, SQL'de yok, kaynağı VAT Entry | 6 |
| `No. of Customer Ledger Entries` | Integer |  | Müşteri hareketi sayısı; FlowField, SQL'de yok, kaynağı Cust. Ledger Entry | 7 |
| `No. of Vendor Ledger Entries` | Integer |  | Satıcı hareketi sayısı; FlowField, SQL'de yok, kaynağı Vendor Ledger Entry | 8 |
| `No. of Employee Ledger Entries` | Integer |  | Çalışan hareketi sayısı; FlowField, SQL'de yok, kaynağı Employee Ledger Entry | 9 |

## Gen. Jnl. Dim. Filter

Yinelenen günlükte boyuta göre bakiye kaydının süzgeçleri

> Tablo numarası 357. SQL adı: Business Central'da `[ŞİRKET ADI$Gen_ Jnl_ Dim_ Filter$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Gen_ Jnl_ Dim_ Filter]`.

**Birincil anahtar:** `Journal Template Name`, `Journal Batch Name`, `Journal Line No.`, `Dimension Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Journal Template Name` | Code | 10 | Günlük şablonu adı | 1 |
| `Journal Batch Name` | Code | 10 | Günlük grubu adı | 2 |
| `Journal Line No.` | Integer |  | Günlük satırı numarası | 3 |
| `Dimension Code` | Code | 20 | Boyut kodu | 4 |
| `Dimension Value Filter` | Text | 250 | Boyut değeri süzgeci (alan, saklanır) | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `Journal Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Name ile eşleşir; Journal Template Name = Journal Template Name |
| `Journal Line No.` | [`Gen. Journal Line`](#gen-journal-line) | Line No. ile eşleşir; Journal Template Name = Journal Template Name; Journal Batch Name = Journal Batch Name |
| `Dimension Code` | [`Dimension`](#dimension) | Code ile eşleşir |

## Deferral Header Archive

Arşivlenen belgelerin erteleme planı başlığı

> Tablo numarası 5127. SQL adı: Business Central'da `[ŞİRKET ADI$Deferral Header Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Deferral Header Archive]`.

**Birincil anahtar:** `Deferral Doc. Type`, `Document Type`, `Document No.`, `Doc. No. Occurrence`, `Version No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Ertelemenin belge türü (0 Alış, 1 Satış, 2 Genel muhasebe) | 1 |
| `Document Type` | Integer |  | Belge türü | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Line No.` | Integer |  | Satır numarası | 6 |
| `Deferral Code` | Code | 10 | Erteleme şablonu kodu | 7 |
| `Amount to Defer` | Decimal |  | Ertelenecek tutar | 8 |
| `Amount to Defer (LCY)` | Decimal |  | Ertelenecek tutar, yerel para biriminde | 9 |
| `Calc. Method` | Enum |  | Hesaplama yöntemi (0 Doğrusal, 1 Dönemlere eşit, 2 Dönemdeki güne göre, 3 Kullanıcı tanımlı) | 10 |
| `Start Date` | Date |  | Başlangıç tarihi | 11 |
| `No. of Periods` | Integer |  | Dönem sayısı | 12 |
| `Schedule Description` | Text | 100 | Plan açıklaması | 13 |
| `Initial Amount to Defer` | Decimal |  | İlk ertelenecek tutar | 14 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 15 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Deferral Code` | [`Deferral Template`](#deferral-template) | Deferral Code ile eşleşir |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |

## Deferral Line Archive

Arşivlenen belgelerin erteleme planı satırları

> Tablo numarası 5128. SQL adı: Business Central'da `[ŞİRKET ADI$Deferral Line Archive$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Deferral Line Archive]`.

**Birincil anahtar:** `Deferral Doc. Type`, `Document Type`, `Document No.`, `Doc. No. Occurrence`, `Version No.`, `Line No.`, `Posting Date`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Deferral Doc. Type` | Enum |  | Ertelemenin belge türü (0 Alış, 1 Satış, 2 Genel muhasebe) | 1 |
| `Document Type` | Integer |  | Belge türü | 4 |
| `Document No.` | Code | 20 | Belge numarası | 5 |
| `Line No.` | Integer |  | Satır numarası | 6 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 7 |
| `Description` | Text | 100 | Açıklama | 8 |
| `Amount` | Decimal |  | Tutar | 9 |
| `Amount (LCY)` | Decimal |  | Tutar, yerel para biriminde | 10 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 11 |
| `Version No.` | Integer |  | Sürüm numarası | 5047 |
| `Doc. No. Occurrence` | Integer |  | Belge numarasının kaçıncı kullanımı | 5048 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Deferral Doc. Type` | [`Deferral Header Archive`](#deferral-header-archive) | Deferral Doc. Type ile eşleşir |
| `Document Type` | [`Deferral Header Archive`](#deferral-header-archive) | Document Type ile eşleşir |
| `Document No.` | [`Deferral Header Archive`](#deferral-header-archive) | Document No. ile eşleşir |
| `Line No.` | [`Deferral Header Archive`](#deferral-header-archive) | Line No. ile eşleşir |

## Curr. Exch. Rate Update Setup

Kurları web hizmetinden alma ayarları

> Tablo numarası 1650. SQL adı: Business Central'da `[ŞİRKET ADI$Curr_ Exch_ Rate Update Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Curr_ Exch_ Rate Update Setup]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 250 | Açıklama | 2 |
| `Web Service URL` | Blob |  | Kur hizmetinin web adresi | 3 |
| `Enabled` | Boolean |  | Etkin | 5 |
| `Service Provider` | Text | 30 | Hizmet sağlayıcı | 10 |
| `Terms of Service` | Text | 250 | Hizmet koşulları bağlantısı | 11 |
| `Data Exch. Def Code` | Code | 20 | Veri alışverişi tanımı kodu | 20 |
| `Log Web Requests` | Boolean |  | Web isteklerini günlüğe yaz | 21 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Data Exch. Def Code` | [`Data Exch. Def`](23-veri-entegrasyon.md#data-exch-def) | Code ile eşleşir |

## Dimension Correction

Kaydedilmiş muhasebe kayıtlarında boyut düzeltme işlemleri

> Tablo numarası 2582. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension Correction$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension Correction]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Status` | Option |  | Durum (0 Taslak, 1 İşlemde, 2 Doğrulama sürüyor, 3 Başarısız, 4 Tamamlandı, 5 Geri alma sürüyor, 6 Geri alındı) | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Generated Set IDs` | Boolean |  | Boyut kümeleri üretildi | 6 |
| `Total Updated Ledger Entries` | Integer |  | Güncellenen toplam hareket sayısı | 7 |
| `Invalidated` | Boolean |  | Geçersiz kılındı; FlowField, SQL'de yok, kaynağı Invalidated Dim Correction | 8 |
| `Total Selected Ledger Entries` | Integer |  | Seçilen toplam hareket sayısı | 9 |
| `Undo Last Ledger Entry No.` | Integer |  | Geri almanın ulaştığı son hareket | 10 |
| `Error Message` | Text | 2048 | Hata iletisi | 11 |
| `Completed` | Boolean |  | Tamamlandı | 12 |
| `Last Job Queue Entry ID` | Guid |  | Son iş kuyruğu kaydı | 13 |
| `Generated Selected Entries` | Boolean |  | Seçilen hareketler hazırlandı | 14 |
| `Validated Selected Entries` | Boolean |  | Seçilen hareketler doğrulandı | 15 |
| `Last Updated Entry No.` | Integer |  | Güncellenen son hareket numarası | 16 |
| `Last Validated Entry No.` | Integer |  | Doğrulanan son hareket numarası | 17 |
| `Started Correction` | Boolean |  | Düzeltme başladı | 18 |
| `Validation Errors Register ID` | Guid |  | Doğrulama hatalarının defter numarası | 19 |
| `Validated At` | DateTime |  | Doğrulama zamanı | 20 |
| `Validation Message` | Blob |  | Doğrulama iletisi | 21 |
| `Update Analysis Views` | Boolean |  | Analiz görünümlerini de güncelle | 30 |
| `Update Analysis Views Status` | Option |  | Analiz görünümü güncelleme durumu (0 boş, 1 İşlemde, 2 Başarısız, 3 Tamamlandı) | 31 |
| `Update Analysis Views Error` | Blob |  | Analiz görünümü güncelleme hatası | 32 |
| `Analysis View Update Type` | Option |  | Analiz görünümü güncelleme türü (0 boş, 1 Hepsi) | 33 |
| `Update Analysis View Job ID` | Guid |  | Analiz görünümünü güncelleyen iş | 34 |

## Dim Correction Change

Boyut düzeltmesinde değişecek boyut değerleri

> Tablo numarası 2581. SQL adı: Business Central'da `[ŞİRKET ADI$Dim Correction Change$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dim Correction Change]`.

**Birincil anahtar:** `Dimension Correction Entry No.`, `Dimension Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Dimension Correction Entry No.` | Integer |  | Boyut düzeltmesinin kayıt numarası | 1 |
| `Dimension Code` | Code | 20 | Boyut kodu | 2 |
| `Dimension Value` | Text | 100 | Eski boyut değeri | 3 |
| `New Value` | Text | 100 | Yeni değer | 4 |
| `New Value ID` | Integer |  | Yeni boyut değerinin numarası | 5 |
| `Change Type` | Option |  | Değişiklik türü (0 boş, 1 Değiştir, 2 Toplama, 3 Çıkar) | 6 |
| `Dimension Values` | Blob |  | Etkilenen boyut değerleri | 10 |
| `Dimension Value Count` | Integer |  | Boyut değeri sayısı | 11 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Dimension Correction Entry No.` | [`Dimension Correction`](#dimension-correction) | Entry No. ile eşleşir |
| `Dimension Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension Value` | [`Dimension Value`](#dimension-value) | Name ile eşleşir; Dimension Code = Dimension Code |

## Dim Correct Selection Criteria

Boyut düzeltmesinde kayıtları seçen ölçütler

> Tablo numarası 2585. SQL adı: Business Central'da `[ŞİRKET ADI$Dim Correct Selection Criteria$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dim Correct Selection Criteria]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Dimension Correction Entry No.` | Integer |  | Boyut düzeltmesinin kayıt numarası | 2 |
| `Selection Filter` | Blob |  | Seçim süzgeci | 3 |
| `Filter Type` | Option |  | Seçim yöntemi (0 boş, 1 Hariç, 2 İlişkili kayıtlar, 3 Özel süzgeç, 4 Boyuta göre) | 4 |
| `Dimension Set IDs` | Blob |  | Boyut kümesi numaraları | 5 |
| `Last Entry No.` | Integer |  | Son işlenen kayıt numarası | 6 |
| `Language Id` | Integer |  | Dil numarası | 7 |
| `UTF16 Encoding` | Boolean |  | Metin UTF-16 ile saklandı | 8 |

## Dim Correction Entry Log

Boyut düzeltmesinin işlediği kayıt aralıkları

> Tablo numarası 2583. SQL adı: Business Central'da `[ŞİRKET ADI$Dim Correction Entry Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dim Correction Entry Log]`.

**Birincil anahtar:** `Dimension Correction Entry No.`, `Start Entry No.`, `End Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Dimension Correction Entry No.` | Integer |  | Boyut düzeltmesinin kayıt numarası | 1 |
| `Start Entry No.` | Integer |  | İlk hareket numarası | 2 |
| `End Entry No.` | Integer |  | Son hareket numarası | 3 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Dimension Correction Entry No.` | [`Dimension Correction`](#dimension-correction) | Entry No. ile eşleşir |
| `Start Entry No.` | [`Dimension Correction`](#dimension-correction) | Entry No. ile eşleşir |
| `End Entry No.` | [`Dimension Correction`](#dimension-correction) | Entry No. ile eşleşir |

## Invalidated Dim Correction

Sonraki düzeltmenin geçersiz kıldığı boyut düzeltmeleri

> Tablo numarası 2587. SQL adı: Business Central'da `[ŞİRKET ADI$Invalidated Dim Correction$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Invalidated Dim Correction]`.

**Birincil anahtar:** `Node Id`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Node Id` | Integer |  | Düğüm numarası | 1 |
| `Parent Node Id` | Integer |  | Üst düğüm numarası | 2 |
| `Invalidated Entry No.` | Integer |  | Geçersiz kalan düzeltme numarası | 3 |
| `Invalidated By Entry No.` | Integer |  | Geçersiz kılan düzeltme numarası | 4 |

## Dim. Value per Account

Hesap bazında izin verilen boyut değerleri

> Tablo numarası 356. SQL adı: Business Central'da `[ŞİRKET ADI$Dim_ Value per Account$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dim_ Value per Account]`.

**Birincil anahtar:** `Table ID`, `No.`, `Dimension Code`, `Dimension Value Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `No.` | Code | 20 | Numara | 2 |
| `Dimension Code` | Code | 20 | Boyut kodu | 3 |
| `Dimension Value Code` | Code | 20 | Boyut değeri kodu | 4 |
| `Dimension Value Name` | Text | 50 | Boyut değeri adı; FlowField, SQL'de yok, kaynağı Dimension Value | 6 |
| `Dimension Value Type` | Option |  | Boyut değeri türü (0 Standart, 1 Başlık, 2 Toplam, 3 Toplam başı, 4 Toplam sonu); FlowField, SQL'de yok, kaynağı Dimension Value | 7 |
| `Indentation` | Integer |  | Girinti düzeyi; FlowField, SQL'de yok, kaynağı Dimension Value | 8 |
| `Allowed` | Boolean |  | Bu hesapta kullanılabilir | 10 |

## Dimensions Template

Kart şablonlarına bağlı varsayılan boyutlar

> Tablo numarası 1302. SQL adı: Business Central'da `[ŞİRKET ADI$Dimensions Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimensions Template]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Dimension Code` | Code | 20 | Boyut kodu | 3 |
| `Dimension Value Code` | Code | 20 | Boyut değeri kodu | 4 |
| `Value Posting` | Enum |  | Boyut değeri zorunluluk kuralı (0 boş, 1 Kod zorunlu, 2 Aynı kod, 3 Kod girilemez) | 5 |
| `Description` | Text | 100 | Açıklama | 50 |
| `Table Id` | Integer |  | Tablo numarası | 51 |
| `Master Record Template Code` | Code | 10 | Ana kayıt şablonu kodu | 52 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Dimension Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Dimension Value Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Dimension Code = Dimension Code |

## Change Global Dim. Header

Genel boyut değiştirme işinin ayarları

> Tablo numarası 484. SQL adı: Business Central'da `[ŞİRKET ADI$Change Global Dim_ Header$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Change Global Dim_ Header]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Old Global Dimension 1 Code` | Code | 20 | Eski 1. genel boyut kodu | 2 |
| `Old Global Dimension 2 Code` | Code | 20 | Eski 2. genel boyut kodu | 3 |
| `Global Dimension 1 Code` | Code | 20 | 1. genel boyut değeri kodu | 4 |
| `Global Dimension 2 Code` | Code | 20 | 2. genel boyut değeri kodu | 5 |
| `Parallel Processing` | Boolean |  | Paralel çalıştır | 6 |
| `Change Type 1` | Option |  | 1. boyutta yapılacak değişiklik (0 Yok, 1 Boş, 2 Değiştir, 3 Yeni) | 7 |
| `Change Type 2` | Option |  | 2. boyutta yapılacak değişiklik (0 Yok, 1 Boş, 2 Değiştir, 3 Yeni) | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Old Global Dimension 1 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Old Global Dimension 2 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Global Dimension 1 Code` | [`Dimension`](#dimension) | Code ile eşleşir |
| `Global Dimension 2 Code` | [`Dimension`](#dimension) | Code ile eşleşir |

## Change Global Dim. Log Entry

Genel boyut değiştirme işinin tablo bazında ilerlemesi

> Tablo numarası 483. SQL adı: Business Central'da `[ŞİRKET ADI$Change Global Dim_ Log Entry$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Change Global Dim_ Log Entry]`.

**Birincil anahtar:** `Table ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Table ID` | Integer |  | Tablo numarası | 1 |
| `Table Name` | Text | 50 | Tablo adı | 2 |
| `Total Records` | Integer |  | Toplam kayıt sayısı | 3 |
| `Completed Records` | Integer |  | İşlenen kayıt sayısı | 4 |
| `Progress` | Decimal |  | İlerleme (%) | 5 |
| `Status` | Option |  | Durum (0 boş, 1 Zamanlandı, 2 Sürüyor, 3 Tamamlandı, 4 Eksik) | 6 |
| `Task ID` | Guid |  | Zamanlanmış görev kimliği | 7 |
| `Session ID` | Integer |  | Oturum numarası | 8 |
| `Change Type 1` | Option |  | 1. boyutta yapılacak değişiklik (0 Yok, 1 Boş, 2 Değiştir, 3 Yeni) | 9 |
| `Change Type 2` | Option |  | 2. boyutta yapılacak değişiklik (0 Yok, 1 Boş, 2 Değiştir, 3 Yeni) | 10 |
| `Global Dim.1 Field No.` | Integer |  | Tabloda 1. genel boyutun alan numarası | 11 |
| `Global Dim.2 Field No.` | Integer |  | Tabloda 2. genel boyutun alan numarası | 12 |
| `Dim. Set ID Field No.` | Integer |  | Tabloda boyut kümesinin alan numarası | 13 |
| `Primary Key Field No.` | Integer |  | Birincil anahtarın alan numarası | 14 |
| `Parent Table ID` | Integer |  | Üst tablo numarası | 15 |
| `Is Parent Table` | Boolean |  | Üst tablo mu | 16 |
| `Earliest Start Date/Time` | DateTime |  | En erken başlama zamanı | 17 |
| `Remaining Duration` | Duration |  | Kalan süre | 18 |
| `Server Instance ID` | Integer |  | Sunucu örneği numarası | 19 |

## Date Compr. Register

Tarih sıkıştırma çalıştırmaları

> Tablo numarası 87. SQL adı: Business Central'da `[ŞİRKET ADI$Date Compr_ Register$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Date Compr_ Register]`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Integer |  | Numara | 1 |
| `Creation Date` | Date |  | Oluşturma tarihi | 2 |
| `Table Caption` | Text | 250 | Tablo adı; FlowField, SQL'de yok, kaynağı AllObjWithCaption | 3 |
| `Period Length` | Option |  | Dönem uzunluğu (0 Gün, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl, 5 Dönem) | 4 |
| `Ending Date` | Date |  | Bitiş tarihi | 5 |
| `No. of New Records` | Integer |  | Oluşan yeni kayıt sayısı | 6 |
| `No. Records Deleted` | Integer |  | Silinen kayıt sayısı | 7 |
| `User ID` | Code | 50 | Kullanıcı | 8 |
| `Filter` | Text | 250 | Süzgeç | 9 |
| `Starting Date` | Date |  | Başlangıç tarihi | 10 |
| `Table ID` | Integer |  | Tablo numarası | 11 |
| `Register No.` | Integer |  | Kayıt defteri numarası | 12 |
| `Source Code` | Code | 10 | Kaynak kodu | 13 |
| `Retain Field Contents` | Text | 80 | Korunan alan içerikleri | 14 |
| `Retain Totals` | Text | 80 | Korunan toplamlar | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |
| `Register No.` | [`G/L Register`](#gl-register) | No. ile eşleşir; Table ID = 17 iken |
| `Register No.` | [`Item Register`](08-stok.md#item-register) | No. ile eşleşir; Table ID = 32 iken |
| `Register No.` | [`Resource Register`](12-proje-kaynak.md#resource-register) | No. ile eşleşir; Table ID = 203 iken |
| `Register No.` | [`Job Register`](12-proje-kaynak.md#job-register) | No. ile eşleşir; Table ID = 169 iken |
| `Register No.` | [`FA Register`](13-duran-varlik.md#fa-register) | No. ile eşleşir; Table ID = 5601 iken |
| `Register No.` | [`Insurance Register`](13-duran-varlik.md#insurance-register) | No. ile eşleşir; Table ID = 5629 iken |
| `Register No.` | [`Warehouse Register`](09-depo.md#warehouse-register) | No. ile eşleşir; Table ID = 7312 iken |
| `Source Code` | [`Source Code`](20-genel.md#source-code) | Code ile eşleşir |

## Dimension Perspective Name

Mali raporlar için boyut perspektifleri

> Tablo numarası 8363. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension Perspective Name$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension Perspective Name]`.

**Birincil anahtar:** `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `Internal Description` | Text | 250 | İç açıklama | 3 |
| `Perspective Type` | Enum |  | Perspektif türü (0 Özel, 1 1. boyut, 2 2. boyut, 3 3. boyut, 4 4. boyut, 5 5. boyut, 6 6. boyut, 7 7. boyut, 8 8. boyut, 9 İş birimi) | 4 |
| `Analysis View Name` | Code | 10 | Analiz görünümü adı | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Analysis View Name` | [`Analysis View`](#analysis-view) | Code ile eşleşir |

## Dimension Perspective Line

Boyut perspektifinin satırları

> Tablo numarası 8364. SQL adı: Business Central'da `[ŞİRKET ADI$Dimension Perspective Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Dimension Perspective Line]`.

**Birincil anahtar:** `Name`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Name` | Code | 10 | Ad | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Perspective Header` | Text | 30 | Perspektif başlığı | 4 |
| `Business Unit Totaling` | Text | 80 | İş birimi toplamı | 7 |
| `Dimension 1 Totaling` | Text | 80 | 1. boyut toplamı | 8 |
| `Dimension 2 Totaling` | Text | 80 | 2. boyut toplamı | 9 |
| `Dimension 3 Totaling` | Text | 80 | 3. boyut toplamı | 10 |
| `Dimension 4 Totaling` | Text | 80 | 4. boyut toplamı | 11 |
| `Dimension 5 Totaling` | Text | 80 | 5. boyut toplamı | 12 |
| `Dimension 6 Totaling` | Text | 80 | 6. boyut toplamı | 13 |
| `Dimension 7 Totaling` | Text | 80 | 7. boyut toplamı | 14 |
| `Dimension 8 Totaling` | Text | 80 | 8. boyut toplamı | 15 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Name` | [`Dimension Perspective Name`](#dimension-perspective-name) | Name ile eşleşir |
| `Business Unit Totaling` | [`Business Unit`](19-sirketler-arasi.md#business-unit) | Code ile eşleşir |

## Financial Report Category

Mali rapor kategorileri

> Tablo numarası 8391. SQL adı: Business Central'da `[ŞİRKET ADI$Financial Report Category$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Financial Report Category]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Name` | Text | 100 | Ad | 2 |
| `Description` | Text | 250 | Açıklama | 3 |

## Financial Report Status

Mali rapor durumları

> Tablo numarası 8395. SQL adı: Business Central'da `[ŞİRKET ADI$Financial Report Status$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Financial Report Status]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 10 | Kod | 1 |
| `Name` | Text | 50 | Ad | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Blocked` | Boolean |  | Bloke | 4 |

## Financial Report Schedule

Mali raporların zamanlanmış gönderimi

> Tablo numarası 8360. SQL adı: Business Central'da `[ŞİRKET ADI$Financial Report Schedule$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Financial Report Schedule]`.

**Birincil anahtar:** `Financial Report Name`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Financial Report Name` | Code | 10 | Mali rapor adı | 1 |
| `Code` | Code | 20 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Export to Excel` | Boolean |  | Excel'e aktar | 4 |
| `Export to PDF` | Boolean |  | PDF'e aktar | 5 |
| `Excel Template Code` | Code | 20 | Excel şablonu kodu | 6 |
| `Send Email` | Boolean |  | E-posta gönder | 7 |
| `Next Run Date/Time` | DateTime |  | Sonraki çalışma zamanı | 8 |
| `Recurrence Run Date Formula` | DateFormula |  | Yineleme tarihi formülü | 9 |
| `Expiration Date/Time` | DateTime |  | Bitiş zamanı sınırı | 10 |
| `Report Filters` | Blob |  | Rapor süzgeçleri | 11 |
| `Report Parameters` | Blob |  | Rapor parametreleri | 12 |
| `Financial Report Row Group` | Code | 10 | Mali raporun satır grubu | 13 |
| `Financial Report Column Group` | Code | 10 | Mali raporun sütun grubu | 14 |
| `Start Date Filter Formula` | DateFormula |  | Başlangıç tarihi formülü | 15 |
| `End Date Filter Formula` | DateFormula |  | Bitiş tarihi formülü | 16 |
| `Date Filter Period Formula` | Code | 20 | Dönem formülü | 17 |
| `Date Filter Period Formula LID` | Integer |  | Dönem formülünün yazıldığı dil (LCID) | 18 |
| `No. of Recipients` | Integer |  | Alıcı sayısı; FlowField, SQL'de yok, kaynağı Financial Report Recipient | 19 |
| `Custom Filters` | Boolean |  | Özel süzgeç var | 20 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Financial Report Name` | [`Financial Report`](#financial-report) | Name ile eşleşir |
| `Excel Template Code` | [`Fin. Report Excel Template`](#fin-report-excel-template) | Code ile eşleşir; Financial Report Name = Financial Report Name |
| `Financial Report Row Group` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |
| `Financial Report Column Group` | [`Column Layout Name`](#column-layout-name) | Name ile eşleşir |

## Financial Report Recipient

Zamanlanmış mali raporun alıcıları

> Tablo numarası 8362. SQL adı: Business Central'da `[ŞİRKET ADI$Financial Report Recipient$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Financial Report Recipient]`.

**Birincil anahtar:** `Financial Report Name`, `Financial Report Schedule Code`, `User ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Financial Report Name` | Code | 10 | Mali rapor adı | 1 |
| `Financial Report Schedule Code` | Code | 20 | Mali rapor zamanlama kodu | 2 |
| `User ID` | Text | 65 | Kullanıcı | 3 |
| `User Full Name` | Text | 100 | Kullanıcının tam adı; FlowField, SQL'de yok, kaynağı User | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Financial Report Name` | [`Financial Report`](#financial-report) | Name ile eşleşir |
| `Financial Report Schedule Code` | [`Financial Report Schedule`](#financial-report-schedule) | Code ile eşleşir; Financial Report Name = Financial Report Name |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Financial Report Export Log

Gönderilen mali raporların günlüğü

> Tablo numarası 8361. SQL adı: Business Central'da `[ŞİRKET ADI$Financial Report Export Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Financial Report Export Log]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Financial Report Name` | Code | 10 | Mali rapor adı | 2 |
| `Financial Report Schedule Code` | Code | 20 | Mali rapor zamanlama kodu | 3 |
| `Start Date/Time` | DateTime |  | Başlangıç zamanı | 4 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Financial Report Name` | [`Financial Report`](#financial-report) | Name ile eşleşir |
| `Financial Report Schedule Code` | [`Financial Report Schedule`](#financial-report-schedule) | Code ile eşleşir; Financial Report Name = Financial Report Name |

## Financial Report Audit Log

Mali raporların kim tarafından ne zaman çalıştırıldığı

> Tablo numarası 8390. SQL adı: Business Central'da `[ŞİRKET ADI$Financial Report Audit Log$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Financial Report Audit Log]`.

**Birincil anahtar:** `Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Entry No.` | Integer |  | Kayıt numarası | 1 |
| `Report Name` | Code | 10 | Raporun adı | 2 |
| `Report Description` | Text | 80 | Raporun açıklaması; FlowField, SQL'de yok, kaynağı Financial Report | 3 |
| `User` | Code | 50 | Kullanıcı | 4 |
| `Format` | Enum |  | Biçim (0 Görüntüleme, 1 PDF, 2 Excel) | 5 |
| `Scheduled` | Boolean |  | Zamanlandı | 6 |
| `Run at Date (UTC)` | Date |  | Çalıştırma tarihi (UTC) | 7 |
| `Run at Time (UTC)` | Time |  | Çalıştırma saati (UTC) | 8 |
| `Date Filter Type` | Enum |  | Tarih süzgeci türü (0 Boş, 1 Son 30 gün, 2 Yıl başından bugüne); FlowFilter, SQL'de yok | 100 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Report Name` | [`Financial Report`](#financial-report) | Name ile eşleşir |
| `User` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Fin. Report Excel Template

Mali raporların Excel şablonları

> Tablo numarası 764. SQL adı: Business Central'da `[ŞİRKET ADI$Fin_ Report Excel Template$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fin_ Report Excel Template]`.

**Birincil anahtar:** `Financial Report Name`, `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Financial Report Name` | Code | 10 | Mali rapor adı | 1 |
| `Code` | Code | 50 | Kod | 2 |
| `Description` | Text | 100 | Açıklama | 3 |
| `Template` | Blob |  | Şablon | 4 |
| `File Name` | Text | 250 | Dosya adı | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Financial Report Name` | [`Financial Report`](#financial-report) | Name ile eşleşir |

## Financial Report Package

Birlikte gönderilen mali rapor paketleri

> Tablo numarası 8371. SQL adı: Business Central'da `[ŞİRKET ADI$Financial Report Package$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Financial Report Package]`.

**Birincil anahtar:** `Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Code` | Code | 20 | Kod | 1 |
| `Description` | Text | 100 | Açıklama | 2 |
| `InternalDescription` | Text | 500 | İç açıklama | 3 |
| `No. of Schedules` | Integer |  | Zamanlama sayısı; FlowField, SQL'de yok, kaynağı Fin. Report Package Schedule | 4 |

## Fin. Report Package Report

Paketteki mali raporlar

> Tablo numarası 8372. SQL adı: Business Central'da `[ŞİRKET ADI$Fin_ Report Package Report$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fin_ Report Package Report]`.

**Birincil anahtar:** `Package Code`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Line No.` | Integer |  | Satır numarası | 2 |
| `Financial Report Name` | Code | 10 | Mali rapor adı | 3 |
| `Start Date Filter Formula` | DateFormula |  | Başlangıç tarihi formülü | 4 |
| `End Date Filter Formula` | DateFormula |  | Bitiş tarihi formülü | 5 |
| `Report Parameters` | Blob |  | Rapor parametreleri | 6 |
| `Date Filter Period Formula` | Code | 20 | Dönem formülü | 7 |
| `Date Filter Period Formula LID` | Integer |  | Dönem formülünün yazıldığı dil (LCID) | 8 |
| `Custom Filters` | Boolean |  | Özel süzgeç var | 9 |
| `Report Filters` | Blob |  | Rapor süzgeçleri | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Financial Report Package`](#financial-report-package) | Code ile eşleşir |
| `Financial Report Name` | [`Financial Report`](#financial-report) | Name ile eşleşir |

## Fin. Report Package Schedule

Mali rapor paketinin gönderim zamanlaması

> Tablo numarası 8373. SQL adı: Business Central'da `[ŞİRKET ADI$Fin_ Report Package Schedule$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fin_ Report Package Schedule]`.

**Birincil anahtar:** `Package Code`, `Schedule Code`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Schedule Code` | Code | 20 | Zamanlama kodu | 2 |
| `Name` | Text | 100 | Ad | 3 |
| `Send Email` | Boolean |  | E-posta gönder | 4 |
| `Next Run Date/Time` | DateTime |  | Sonraki çalışma zamanı | 5 |
| `Recurrence Run Date Formula` | DateFormula |  | Yineleme tarihi formülü | 6 |
| `Expiration Date/Time` | DateTime |  | Bitiş zamanı sınırı | 7 |
| `No. of Recipients` | Integer |  | Alıcı sayısı; FlowField, SQL'de yok, kaynağı Fin. Report Package Recipient | 8 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Financial Report Package`](#financial-report-package) | Code ile eşleşir |

## Fin. Report Package Recipient

Mali rapor paketinin alıcıları

> Tablo numarası 8374. SQL adı: Business Central'da `[ŞİRKET ADI$Fin_ Report Package Recipient$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Fin_ Report Package Recipient]`.

**Birincil anahtar:** `Package Code`, `Schedule Code`, `User ID`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Package Code` | Code | 20 | Paket kodu | 1 |
| `Schedule Code` | Code | 20 | Zamanlama kodu | 2 |
| `User ID` | Text | 50 | Kullanıcı | 3 |
| `User Full Name` | Text | 80 | Kullanıcının tam adı; FlowField, SQL'de yok, kaynağı User | 4 |
| `User Email` | Text | 100 | Kullanıcının e-postası; FlowField, SQL'de yok, kaynağı User Setup | 5 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Package Code` | [`Fin. Report Package Schedule`](#fin-report-package-schedule) | Package Code ile eşleşir |
| `Schedule Code` | [`Fin. Report Package Schedule`](#fin-report-package-schedule) | Schedule Code ile eşleşir; Package Code = Package Code |
| `User ID` | [`User`](30-platform.md#user) | User Name ile eşleşir |

## Acc. Sched. KPI Web Srv. Setup

Mali göstergeleri web servisiyle yayımlama ayarları

> Tablo numarası 135. SQL adı: Business Central'da `[ŞİRKET ADI$Acc_ Sched_ KPI Web Srv_ Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Acc_ Sched_ KPI Web Srv_ Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Code | 10 | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `Forecasted Values Start` | Option |  | Tahmin değerlerinin başladığı yer (0 Son kapalı dönemden sonra, 1 Bugünden sonra) | 2 |
| `G/L Budget Name` | Code | 10 | Muhasebe bütçesi adı | 3 |
| `Period` | Option |  | Dönem uzunluğu (0 Mali yıl, son kilitli döneme kadar, 1 Bu mali yıl, 2 Bu takvim yılı, 3 Bu çeyrek, 4 Bu ay, 5 Bugün, 6 Bu dönem, 7 Son kilitli dönem, 8 Bu mali yıl ve önceki 3 yıl) | 4 |
| `View By` | Option |  | Görünüm dönemi (0 Gün, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl, 5 Dönem) | 5 |
| `Web Service Name` | Text | 240 | Web servisi adı | 6 |
| `Published` | Boolean |  | Yayımlandı; FlowField, SQL'de yok, kaynağı Web Service | 7 |
| `Data Last Updated` | DateTime |  | Verinin güncellendiği zaman | 8 |
| `Last G/L Entry Included` | Integer |  | Hesaba katılan son muhasebe kaydı | 9 |
| `Data Time To Live (hours)` | Integer |  | Verinin geçerlilik süresi (saat) | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `G/L Budget Name` | [`G/L Budget Name`](#gl-budget-name) | Name ile eşleşir |

## Acc. Sched. KPI Web Srv. Line

Web servisiyle yayımlanan satır tanımları

> Tablo numarası 136. SQL adı: Business Central'da `[ŞİRKET ADI$Acc_ Sched_ KPI Web Srv_ Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Acc_ Sched_ KPI Web Srv_ Line]`.

**Birincil anahtar:** `Acc. Schedule Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Acc. Schedule Name` | Code | 10 | Satır tanımı adı | 1 |
| `Acc. Schedule Description` | Text | 80 | Satır tanımı açıklaması; FlowField, SQL'de yok, kaynağı Acc. Schedule Name | 2 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Acc. Schedule Name` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |

## Account Schedules Chart Setup

Mali rapor grafiklerinin kullanıcı ayarları

> Tablo numarası 762. SQL adı: Business Central'da `[ŞİRKET ADI$Account Schedules Chart Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Account Schedules Chart Setup]`.

**Birincil anahtar:** `User ID`, `Name`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Text | 132 | Kullanıcı | 1 |
| `Name` | Text | 30 | Ad | 2 |
| `Description` | Text | 250 | Açıklama | 3 |
| `Account Schedule Name` | Code | 10 | Satır tanımı adı | 10 |
| `Column Layout Name` | Code | 10 | Sütun tanımı adı | 20 |
| `Base X-Axis on` | Option |  | Yatay eksende ne gösterilsin (0 Dönem, 1 Rapor satırı, 2 Rapor sütunu) | 30 |
| `Start Date` | Date |  | Başlangıç tarihi | 31 |
| `End Date` | Date |  | Bitiş tarihi | 32 |
| `Period Length` | Option |  | Dönem uzunluğu (0 Gün, 1 Hafta, 2 Ay, 3 Çeyrek, 4 Yıl) | 41 |
| `No. of Periods` | Integer |  | Dönem sayısı | 42 |
| `Last Viewed` | Boolean |  | Son görüntülenen grafik | 50 |
| `Look Ahead` | Boolean |  | İleriye bak | 51 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Account Schedule Name` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |
| `Column Layout Name` | [`Column Layout Name`](#column-layout-name) | Name ile eşleşir |

## Acc. Sched. Chart Setup Line

Mali rapor grafiğinin ölçüleri

> Tablo numarası 763. SQL adı: Business Central'da `[ŞİRKET ADI$Acc_ Sched_ Chart Setup Line$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Acc_ Sched_ Chart Setup Line]`.

**Birincil anahtar:** `User ID`, `Name`, `Account Schedule Line No.`, `Column Layout Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `User ID` | Text | 132 | Kullanıcı | 1 |
| `Name` | Text | 30 | Ad | 2 |
| `Account Schedule Name` | Code | 10 | Satır tanımı adı | 3 |
| `Account Schedule Line No.` | Integer |  | Satır tanımının satır numarası | 4 |
| `Column Layout Name` | Code | 10 | Sütun tanımı adı | 5 |
| `Column Layout Line No.` | Integer |  | Sütun tanımının satır numarası | 6 |
| `Original Measure Name` | Text | 111 | Ölçünün ilk adı | 10 |
| `Measure Name` | Text | 111 | Ölçü adı | 15 |
| `Measure Value` | Text | 30 | Ölçü değeri | 20 |
| `Chart Type` | Enum |  | Grafik türü (0 boş, 1 Satır, 2 Basamaklı çizgi, 3 Sütun, 4 Yığılmış sütun) | 40 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `User ID` | [`Account Schedules Chart Setup`](#account-schedules-chart-setup) | User ID ile eşleşir; Name = Name |
| `Name` | [`Account Schedules Chart Setup`](#account-schedules-chart-setup) | Name ile eşleşir; User ID = User ID |
| `Account Schedule Name` | [`Acc. Schedule Name`](#acc-schedule-name) | Name ile eşleşir |
| `Account Schedule Line No.` | [`Acc. Schedule Line`](#acc-schedule-line) | Line No. ile eşleşir; Schedule Name = Account Schedule Name |
| `Column Layout Name` | [`Column Layout Name`](#column-layout-name) | Name ile eşleşir |
| `Column Layout Line No.` | [`Column Layout`](#column-layout) | Line No. ile eşleşir; Column Layout Name = Column Layout Name |

## Spend Request

Harcama talepleri (kayıttan önce onaylanan harcamalar)

> Tablo numarası 6840. SQL adı: Business Central'da `[ŞİRKET ADI$Spend Request$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Spend Request]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Birincil anahtar:** `No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `No.` | Code | 20 | Numara | 1 |
| `Document Type` | Enum |  | Belge türü (0 boş, 6900 Seyahat talebi) | 2 |
| `Requested By` | Code | 20 | Talep eden | 3 |
| `Status` | Enum |  | Durum (0 Açık, 1 Gönderildi, 2 Onaylandı, 3 Reddedildi, 4 Kapandı) | 6 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 7 |
| `Purpose` | Text | 1000 | Harcamanın amacı | 8 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 9 |
| `Total Expected Amount` | Decimal |  | Beklenen toplam tutar | 10 |
| `Currency Exchange Rate` | Decimal |  | Döviz kuru | 11 |
| `Total Expected Amount (LCY)` | Decimal |  | Beklenen toplam tutar, yerel para biriminde | 12 |
| `Expected Start Date` | Date |  | Beklenen başlangıç tarihi | 13 |
| `Expected End Date` | Date |  | Beklenen bitiş tarihi | 14 |
| `Approved/Rejected by User ID` | Guid |  | Onaylayan veya reddeden kullanıcı | 15 |
| `Approved/Rejected by User Name` | Code | 50 | Onaylayan veya reddeden kullanıcının adı | 16 |
| `Approved/Rejected At` | DateTime |  | Onay veya ret zamanı | 17 |
| `Closed At` | DateTime |  | Kapanma zamanı | 18 |
| `Closed By Document No.` | Code | 20 | Kapatan belge numarası | 19 |
| `Total Spent Amount (LCY)` | Decimal |  | Harcanan toplam tutar, yerel para biriminde; FlowField, SQL'de yok, kaynağı Spend Request To G/L Link | 20 |
| `Total Line Amount (LCY)` | Decimal |  | Satırların toplam tutarı, yerel para biriminde; FlowField, SQL'de yok, kaynağı Spend Request Detail | 21 |
| `Shortcut Dimension 1 Code` | Code | 20 | 1. kısayol boyutu değeri kodu | 29 |
| `Shortcut Dimension 2 Code` | Code | 20 | 2. kısayol boyutu değeri kodu | 30 |
| `Dimension Set ID` | Integer |  | Boyut kümesi numarası | 480 |
| `Requested For` | Code | 20 | Kimin için istendi; Expense Agent eklentisi | 6900 |
| `Business Justification` | Text | 2048 | İş gerekçesi; Expense Agent eklentisi | 6901 |
| `Travel Policy Acknowledgment` | Boolean |  | Seyahat kuralları onayı; Expense Agent eklentisi | 6902 |
| `International Travel` | Boolean |  | Yurt dışı seyahat; Expense Agent eklentisi | 6903 |
| `Origin Country/Region Code` | Code | 10 | Menşe ülke/bölge kodu; Expense Agent eklentisi | 6904 |
| `Dest. Country/Region Code` | Code | 10 | Varış ülkesi/bölgesi kodu; Expense Agent eklentisi | 6905 |
| `Expense Location` | Code | 20 | Masraf yeri; Expense Agent eklentisi | 6908 |
| `Requested For Name` | Text | 100 | Kimin için istendiği (ad); FlowField, SQL'de yok, kaynağı Expense User; Expense Agent eklentisi | 6910 |
| `Actual Start Date and Time` | DateTime |  | Gerçekleşen başlangıç tarihi ve saati; Expense Agent eklentisi | 6911 |
| `Actual End Date and Time` | DateTime |  | Gerçekleşen bitiş tarihi ve saati; Expense Agent eklentisi | 6912 |
| `Submitted By Expense User No.` | Code | 20 | Gönderen masraf kullanıcısının numarası; Expense Agent eklentisi | 6914 |
| `Submitted At` | DateTime |  | Gönderilme zamanı; Expense Agent eklentisi | 6915 |
| `Approval Expense User No.` | Code | 20 | Onaylayan masraf kullanıcısının numarası; Expense Agent eklentisi | 6916 |
| `Rejection Reason` | Text | 2048 | Ret nedeni; Expense Agent eklentisi | 6917 |
| `Approval Expense User Name` | Text | 100 | Onaylayan masraf kullanıcısının adı; FlowField, SQL'de yok, kaynağı Expense User; Expense Agent eklentisi | 6920 |
| `Submitter Comment` | Text | 2048 | Gönderenin yorumu; Expense Agent eklentisi | 6921 |
| `Approver Expense User No.` | Code | 20 | Onaylayacak masraf kullanıcısı numarası; Expense Agent eklentisi | 6922 |
| `Alternate Approver No.` | Code | 20 | Yedek onaylayan numarası; Expense Agent eklentisi | 6924 |
| `Alternate Approver Name` | Text | 100 | Yedek onaylayanın adı; FlowField, SQL'de yok, kaynağı Expense User; Expense Agent eklentisi | 6925 |
| `Primary Approver No.` | Code | 20 | Asıl onaylayanın numarası; Expense Agent eklentisi | 6926 |
| `Start Time Zone` | Text | 180 | Başlangıç saat dilimi; Expense Agent eklentisi | 6927 |
| `End Time Zone` | Text | 180 | Bitiş saat dilimi; Expense Agent eklentisi | 6928 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Requested By` | [`Employee`](14-insan-kaynaklari.md#employee) | No. ile eşleşir |
| `G/L Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `Approved/Rejected by User ID` | [`User`](30-platform.md#user) | User Security ID ile eşleşir |
| `Shortcut Dimension 1 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 1 |
| `Shortcut Dimension 2 Code` | [`Dimension Value`](#dimension-value) | Code ile eşleşir; Global Dimension No. = 2 |
| `Dimension Set ID` | [`Dimension Set Entry`](#dimension-set-entry) | Dimension Set ID ile eşleşir |
| `Requested For` | [`Expense User`](28-masraf.md#expense-user) | No. ile eşleşir |
| `Origin Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Dest. Country/Region Code` | [`Country/Region`](20-genel.md#countryregion) | Code ile eşleşir |
| `Expense Location` | [`Expense Location`](28-masraf.md#expense-location) | No. ile eşleşir |
| `Submitted By Expense User No.` | [`Expense User`](28-masraf.md#expense-user) | No. ile eşleşir |
| `Approval Expense User No.` | [`Expense User`](28-masraf.md#expense-user) | No. ile eşleşir |
| `Approver Expense User No.` | [`Expense User`](28-masraf.md#expense-user) | No. ile eşleşir |
| `Alternate Approver No.` | [`Expense User`](28-masraf.md#expense-user) | No. ile eşleşir |
| `Primary Approver No.` | [`Expense User`](28-masraf.md#expense-user) | No. ile eşleşir |

## Spend Request Detail

Harcama talebinin satırları

> Tablo numarası 6841. SQL adı: Business Central'da `[ŞİRKET ADI$Spend Request Detail$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Spend Request Detail]`.

> Resmî eklentilerin eklediği alanlar listenin sonundadır; yalnızca eklenti kuruluysa bulunur. SQL'de sütun adının sonuna eklenti numarası gelir: Expense Agent `$66efe10c-8033-403b-a86d-77c0887178ba`.

**Birincil anahtar:** `Spend Request No.`, `Line No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 1 |
| `Line No.` | Integer |  | Satır numarası | 3 |
| `Description` | Text | 100 | Açıklama | 4 |
| `Currency Code` | Code | 10 | Para birimi kodu (boş: yerel para birimi) | 5 |
| `Expected Amount` | Decimal |  | Beklenen tutar | 6 |
| `Currency Exchange Rate` | Decimal |  | Döviz kuru | 7 |
| `Expected Amount (LCY)` | Decimal |  | Beklenen tutar, yerel para biriminde | 8 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 10 |
| `Type` | Enum |  | Tür; Expense Agent eklentisi | 6900 |
| `Expense Category Code` | Code | 20 | Masraf kategorisi kodu; Expense Agent eklentisi | 6901 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Spend Request No.` | [`Spend Request`](#spend-request) | No. ile eşleşir |
| `Currency Code` | [`Currency`](#currency) | Code ile eşleşir |
| `G/L Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir |
| `Expense Category Code` | [`Expense Category`](28-masraf.md#expense-category) | Code ile eşleşir |

## Spend Request To G/L Link

Harcama talebi ile muhasebe kaydının bağı

> Tablo numarası 6845. SQL adı: Business Central'da `[ŞİRKET ADI$Spend Request To G_L Link$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Spend Request To G_L Link]`.

**Birincil anahtar:** `Spend Request No.`, `Spend Request Detail No.`, `G/L Entry No.`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Spend Request No.` | Code | 20 | Harcama talebi numarası | 1 |
| `Spend Request Detail No.` | Integer |  | Harcama talebi satır numarası | 2 |
| `G/L Entry No.` | Integer |  | Muhasebe kaydı numarası | 3 |
| `G/L Account No.` | Code | 20 | Ana hesap numarası | 4 |
| `Amount` | Decimal |  | Tutar | 5 |
| `Posting Date` | Date |  | Kayıt (muhasebeleştirme) tarihi | 6 |
| `Document No.` | Code | 20 | Belge numarası | 7 |
| `Detail Description` | Text | 100 | Satır açıklaması; FlowField, SQL'de yok, kaynağı Spend Request Detail | 10 |
| `Posting Description` | Text | 100 | Kayıt açıklaması; FlowField, SQL'de yok, kaynağı G/L Entry | 12 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `Spend Request No.` | [`Spend Request`](#spend-request) | No. ile eşleşir |
| `G/L Entry No.` | [`G/L Entry`](#gl-entry) | Entry No. ile eşleşir |
| `G/L Account No.` | [`G/L Account`](#gl-account) | No. ile eşleşir |

## Payroll Setup

Bordro içe aktarma kurulumu (tek satır)

> Tablo numarası 1660. SQL adı: Business Central'da `[ŞİRKET ADI$Payroll Setup$437dbf0e-84ff-417a-965d-ed2bb9650972]`, NAV'da (o sürümde varsa) `[ŞİRKET ADI$Payroll Setup]`.

**Birincil anahtar:** `Primary Key`

**Alanlar**

| Alan | Tip | Uzunluk | Açıklama | No |
|---|---|---|---|---|
| `Primary Key` | Integer |  | Birincil anahtar (tabloda tek satır vardır, değeri boştur) | 1 |
| `General Journal Template Name` | Code | 10 | Genel günlük şablonu adı | 2 |
| `General Journal Batch Name` | Code | 10 | Genel günlük grubu adı | 3 |
| `User Name` | Code | 50 | Kullanıcı adı | 10 |

**İlişkiler**

| Alan | Tablo | Koşul |
|---|---|---|
| `General Journal Template Name` | [`Gen. Journal Template`](#gen-journal-template) | Name ile eşleşir |
| `General Journal Batch Name` | [`Gen. Journal Batch`](#gen-journal-batch) | Name ile eşleşir; Journal Template Name = General Journal Template Name |
