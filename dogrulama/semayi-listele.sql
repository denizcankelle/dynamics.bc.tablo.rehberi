-- Business Central veya NAV veritabanındaki tablo ve sütunları listeler (SQL Server, yalnızca okuma).
-- Yalnızca tablo, sütun, tip ve uzunluk bilgisini okur; müşteri, belge veya çalışan kaydı OKUMAZ.
-- CRONUS yerine şirket adınızı SQL'deki haliyle yazın (. / % ' gibi karakterler _ olur).
-- Sonucu başlıklarıyla CSV olarak kaydedin.
SELECT t.name AS TABLO, c.name AS ALAN, y.name AS TIP,
       CASE WHEN y.name IN ('nvarchar', 'nchar') AND c.max_length > 0 THEN c.max_length / 2 ELSE c.max_length END AS UZUNLUK,
       CASE WHEN k.column_id IS NULL THEN 0 ELSE 1 END AS ANAHTAR, c.column_id AS SIRA
FROM sys.tables t
JOIN sys.columns c ON c.object_id = t.object_id
JOIN sys.types y ON y.user_type_id = c.user_type_id
LEFT JOIN sys.indexes i ON i.object_id = t.object_id AND i.is_primary_key = 1
LEFT JOIN sys.index_columns k ON k.object_id = t.object_id AND k.index_id = i.index_id AND k.column_id = c.column_id
WHERE LEFT(t.name, LEN('CRONUS$')) = 'CRONUS$'
   OR t.name NOT LIKE '%$%$%'
ORDER BY t.name, c.column_id;
