-- Tablonun hangi tarihler aralığında olduğu ve en küçük deprem büyüklüğü
SELECT COUNT(*) AS Toplam, MIN(EventDate) AS Ilk, MAX(EventDate) AS Son,
       MIN(Magnitude) AS EnKucuk
FROM vDeprem;

-- Tekrar eden kayıt kontrolü
SELECT EventID, COUNT(*) AS Adet
FROM vDeprem GROUP BY EventID HAVING COUNT(*) > 1;

-- Eksik veya dönüştürülemeyen değerler var mı?
SELECT COUNT(*) AS SorunluSatir
FROM vDeprem
WHERE EventDate IS NULL OR Latitude IS NULL
   OR Longitude IS NULL OR Magnitude IS NULL;